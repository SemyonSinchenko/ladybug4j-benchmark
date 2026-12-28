"""Runs a benchmark: datasets x engines x queries, one worker process per engine.

Never retries. Each execution has a timeout; a hung or crashed worker is killed,
recorded (timeout | crash | oom) and restarted for the next query. Server engines
also get a server-side transaction timeout.

Output: results/raw/<run_id>/
  run.json        environment + settings
  bindings/       parameter bindings per (dataset, query)
  events.jsonl    one line per execution (warmup and measure)
  status.jsonl    one line per (dataset, engine, query): ok | error | timeout | ...
  outputs/        first-round result tables (for validation)
"""

from __future__ import annotations

import json
import os
import queue
import shutil
import signal
import subprocess
import sys
import threading
import time
from dataclasses import asdict, dataclass, field
from pathlib import Path
from typing import Any

from lb4j_bench.engines import registry
from lb4j_bench.harness import envinfo, params
from lb4j_bench.harness.config import Paths, engine_config, load_profile
from lb4j_bench.harness.isolation import Limits, drop_caches, unique_unit, wrap
from lb4j_bench.harness.setup import server_for
from lb4j_bench.queries.catalog import Query, load_catalog, select


@dataclass
class Suite:
    rounds: int = 5
    warmup: dict[str, Any] = field(default_factory=dict)  # WarmupPolicy fields
    timeout_s: float = 300.0  # per execution
    measure_budget_s: float = 300.0  # per query, after >= 1 measured round
    drop_caches: bool = True  # before each (dataset, engine) block, if root


class WorkerDied(Exception):
    pass


class Worker:
    def __init__(self, cmd: list[str], log: Path):
        self.log = open(log, "ab")  # noqa: SIM115
        self.proc = subprocess.Popen(
            cmd,
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            stderr=self.log,
            text=True,
            bufsize=1,
            start_new_session=True,
        )
        self.events: queue.Queue[dict[str, Any] | None] = queue.Queue()
        threading.Thread(target=self._reader, daemon=True).start()

    def _reader(self) -> None:
        assert self.proc.stdout
        for line in self.proc.stdout:
            try:
                self.events.put(json.loads(line))
            except json.JSONDecodeError:
                pass
        self.events.put(None)

    def send(self, task: dict[str, Any]) -> None:
        assert self.proc.stdin
        try:
            self.proc.stdin.write(json.dumps(task) + "\n")
            self.proc.stdin.flush()
        except BrokenPipeError as ex:
            raise WorkerDied from ex

    def next_event(self, timeout_s: float) -> dict[str, Any]:
        try:
            ev = self.events.get(timeout=timeout_s)
        except queue.Empty:
            raise TimeoutError from None
        if ev is None:
            raise WorkerDied
        return ev

    def kill(self) -> None:
        try:
            os.killpg(self.proc.pid, signal.SIGKILL)
        except ProcessLookupError:
            pass
        self.proc.wait()

    def close(self) -> None:
        try:
            self.send({"op": "exit"})
            self.proc.wait(timeout=60)
        except (WorkerDied, subprocess.TimeoutExpired):
            self.kill()

    def death_status(self) -> str:
        rc = self.proc.wait()
        return "oom" if rc in (-9, 137) else f"crash(rc={rc})"


class Run:
    def __init__(
        self,
        paths: Paths,
        run_id: str,
        profile: str,
        engines: list[str],
        datasets: list[str],
        groups: list[str] | None,
        ids: list[str] | None,
        suite: Suite,
        pause: bool = False,
        bindings_from: list[str] | None = None,
    ):
        self.paths, self.run_id, self.profile = paths, run_id, profile
        self.engines, self.datasets, self.suite, self.pause = engines, datasets, suite, pause
        self.catalog = select(load_catalog(paths.queries), groups, ids)
        self.dir = paths.results / "raw" / run_id
        self.dir.mkdir(parents=True, exist_ok=True)
        # Reuse the exact parameter bindings of earlier runs (so their results stay comparable
        # and can be merged into one report); bindings already in this run are kept.
        self.bindings_from = bindings_from or []
        for other in self.bindings_from:
            src = paths.results / "raw" / other / "bindings"
            if not src.exists():
                raise FileNotFoundError(f"--bindings-from {other}: {src} does not exist")
            for f in src.rglob("*.json"):
                dst = self.dir / "bindings" / f.relative_to(src)
                if not dst.exists():
                    dst.parent.mkdir(parents=True, exist_ok=True)
                    shutil.copyfile(f, dst)
        prof = load_profile(paths, profile)
        self.limits = Limits.load(prof.get("limits", "none"), paths.configs)
        self.versions: dict[str, str] = {}

    # ------------------------------------------------------------------ files
    def _append(self, name: str, rec: dict[str, Any]) -> None:
        with open(self.dir / name, "a") as f:
            f.write(json.dumps(rec) + "\n")

    def _status(self, dataset: str, engine: str, q: Query, status: str, **kw: Any) -> None:
        rec = {
            "dataset": dataset,
            "engine": engine,
            "group": q.group,
            "query": q.id,
            "status": status,
            **kw,
        }
        self._append("status.jsonl", rec)
        print(f"  {engine:16s} {q.key:28s} {status} {kw.get('message', '')[:120]}", flush=True)

    def bindings(self, dataset: str, q: Query) -> list[dict[str, Any]]:
        f = self.dir / "bindings" / dataset / f"{q.group.replace('/', '__')}__{q.id}.json"
        if f.exists():
            return json.loads(f.read_text())
        b = [params.encode(x) for x in params.generate(q.params, self.paths.canonical(dataset))]
        f.parent.mkdir(parents=True, exist_ok=True)
        f.write_text(json.dumps(b, indent=1))
        return b

    # ------------------------------------------------------------------ main
    def execute(self) -> None:
        meta = {
            "run_id": self.run_id,
            "profile": self.profile,
            "engines": self.engines,
            "datasets": self.datasets,
            "suite": asdict(self.suite),
            "limits": {"name": self.limits.name, **self.limits.props},
            "env": envinfo.snapshot(self.paths.root),
            "started": time.time(),
            "engine_config": {e: engine_config(self.paths, e, self.profile) for e in self.engines},
            "bindings_from": self.bindings_from,
        }
        (self.dir / "run.json").write_text(json.dumps(meta, indent=2, default=str))
        for dataset in self.datasets:
            family = dataset.split("-sf")[0]
            queries = [q for q in self.catalog if q.dataset == family]
            if not queries:
                continue
            print(f"== {dataset}: {len(queries)} queries", flush=True)
            for q in queries:  # generate bindings up front (same for every engine)
                self.bindings(dataset, q)
            for engine in self.engines:
                self.run_engine(dataset, engine, queries)
        meta["finished"] = time.time()
        meta["engine_versions"] = self.versions
        (self.dir / "run.json").write_text(json.dumps(meta, indent=2, default=str))

    def run_engine(self, dataset: str, engine: str, queries: list[Query]) -> None:
        cls = registry.get(engine)
        cfg = engine_config(self.paths, engine, self.profile)
        db = self.paths.engine_db(engine, dataset)
        if not (db / ".built").exists():
            # a query the engine cannot express stays "not implemented" with or without a db
            for q in queries:
                if q.engines is not None and engine not in q.engines:
                    self._status(dataset, engine, q, "not_supported")
                elif q.text_for(engine, cls.dialect, cls.override_fallbacks) is None:
                    why = q.not_implemented.get(engine)
                    self._status(
                        dataset, engine, q, "not_implemented", **({"message": why} if why else {})
                    )
                else:
                    self._status(dataset, engine, q, "no_database")
            return
        if self.suite.drop_caches:
            drop_caches()
        server = None
        init: dict[str, Any] = {"engine": engine, "workdir": str(db), "config": cfg}
        if cls.kind == "server":
            server = server_for(self.paths, engine, cfg, dataset)
            server.set_query_timeout(self.suite.timeout_s + 5)
            server.configure()
            server.start(self.limits)
            init["endpoint"] = {"uri": server.uri}
        logs = self.dir / "logs"
        logs.mkdir(exist_ok=True)
        worker_limits = Limits() if server else self.limits

        def start() -> Worker:
            cmd = [sys.executable, "-m", "lb4j_bench.harness.worker", json.dumps(init)]
            w = Worker(
                wrap(cmd, worker_limits, unit=unique_unit("lb4j-worker")),
                logs / f"{engine}.{dataset}.log",
            )
            ev = w.next_event(600)
            if ev.get("event") != "ready":
                raise RuntimeError(f"worker failed to start: {ev}")
            self.versions[engine] = ev.get("version", "?")
            return w

        worker: Worker | None = None
        try:
            for q in queries:
                if q.engines is not None and engine not in q.engines:
                    self._status(dataset, engine, q, "not_supported")
                    continue
                text = q.text_for(engine, cls.dialect, cls.override_fallbacks)
                if text is None:
                    why = q.not_implemented.get(engine)
                    self._status(
                        dataset, engine, q, "not_implemented", **({"message": why} if why else {})
                    )
                    continue
                if worker is None:
                    if server and not server.alive(grace_s=0):
                        server.stop()  # died between queries: fresh server, not a retry
                        server.start(self.limits)
                    try:
                        worker = start()
                    except (WorkerDied, TimeoutError, RuntimeError) as ex:
                        self._status(dataset, engine, q, "error", message=f"start: {ex}")
                        continue
                worker = self.run_query(dataset, engine, q, text, worker, server)
        finally:
            if worker:
                worker.close()
            if server:
                server.stop()

    def run_query(
        self, dataset, engine, q: Query, text: tuple[str, str], worker: Worker, server
    ) -> Worker | None:
        timeout = q.timeout_s or self.suite.timeout_s
        out_dir = self.dir / "outputs" / dataset / engine / q.group / q.id
        task = {
            "op": "run",
            "query": q.key,
            "text": text[0],
            "bindings": self.bindings(dataset, q),
            "warmup": self.suite.warmup,
            "rounds": self.suite.rounds,
            "measure_budget_s": self.suite.measure_budget_s,
            "save_dir": str(out_dir),
            "pause": self.pause,
        }
        ctx = {"dataset": dataset, "engine": engine, "group": q.group, "query": q.id}
        n = {"warmup": 0, "measure": 0}
        try:
            worker.send(task)
            while True:
                ev = worker.next_event(timeout if not self.pause else 10**9)
                if ev["event"] == "iter":
                    n[ev["phase"]] += 1
                    self._append(
                        "events.jsonl", {**ctx, **{k: v for k, v in ev.items() if k != "event"}}
                    )
                elif ev["event"] == "done":
                    self._status(dataset, engine, q, "ok", file=text[1], **n)
                    return worker
                elif ev["event"] == "error":
                    if server and not server.alive():
                        # The server died under this query (e.g. cgroup OOM kill): record
                        # that, not the client's connection error, and give the next query
                        # a fresh server + worker.
                        st = server.death_status()
                        self._status(
                            dataset, engine, q, st, file=text[1], message=ev["message"], **n
                        )
                        worker.kill()
                        server.stop()
                        server.start(self.limits)
                        return None
                    self._status(
                        dataset, engine, q, "error", file=text[1], message=ev["message"], **n
                    )
                    return worker
        except TimeoutError:
            worker.kill()
            self._status(dataset, engine, q, "timeout", file=text[1], timeout_s=timeout, **n)
            if server:  # make sure the server-side transaction is gone
                server.stop()
                server.start(self.limits)
            return None
        except WorkerDied:
            st = worker.death_status()
            self._status(dataset, engine, q, st, file=text[1], **n)
            return None
