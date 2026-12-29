"""Single-engine worker process (the process limits and profilers attach to).

    python -m lb4j_bench.harness.worker '<json init>'

Protocol: JSON lines. stdin: tasks; stdout: events; engine logs go to stderr.
  init  {engine, workdir, config, endpoint?}            -> {"event": "ready", ...}
  task  {"op": "run", query, text, bindings, warmup, rounds, measure_budget_s,
         save_dir?, pause?}
        -> {"event": "iter", phase, round, binding, wall_ns, rows}  (one per execution)
        -> {"event": "done"} | {"event": "error", message}
  task  {"op": "exit"}

Cold start (init has "cold": {text, binding, save_dir?}): no tasks; the worker opens the
engine, runs the query once and exits -> {"event": "cold", open_ns, query_ns, wall_ns, rows}
| {"event": "error", message}. See harness/coldstart.py.
"""

from __future__ import annotations

import json
import os
import signal
import sys
import time
import traceback
from pathlib import Path
from typing import Any

import pyarrow.parquet as pq

from lb4j_bench.engines import registry
from lb4j_bench.engines.base import Endpoint, EngineContext
from lb4j_bench.harness import coldstart
from lb4j_bench.harness.params import decode
from lb4j_bench.harness.timing import timed_run
from lb4j_bench.harness.warmup import WarmupPolicy

_OUT = sys.stdout


def emit(**event: Any) -> None:
    _OUT.write(json.dumps(event) + "\n")
    _OUT.flush()


def run_task(engine, task: dict[str, Any]) -> None:
    text = task["text"]
    bindings = [engine.prepare_params(decode(b)) for b in task["bindings"]]
    policy = WarmupPolicy(**task.get("warmup", {}))
    save_dir = Path(task["save_dir"]) if task.get("save_dir") else None

    def round_(phase: str, r: int, save: bool) -> int:
        total = 0
        for i, params in enumerate(bindings):
            ns, table = timed_run(engine, text, params)
            total += ns
            emit(event="iter", phase=phase, round=r, binding=i, wall_ns=ns, rows=table.num_rows)
            if save and save_dir is not None:  # outside the timed region
                save_dir.mkdir(parents=True, exist_ok=True)
                pq.write_table(engine.normalize_result(table), save_dir / f"b{i}.parquet")
        return total

    warm: list[int] = []
    while not policy.done(warm):
        warm.append(round_("warmup", len(warm), save=len(warm) == 0))
    if task.get("pause"):
        print(
            f"[worker] pid={os.getpid()} paused before measurement; send SIGUSR1",
            file=sys.stderr,
            flush=True,
        )
        signal.sigwait({signal.SIGUSR1})
    budget = float(task.get("measure_budget_s", 300))
    start = time.monotonic()
    for r in range(int(task["rounds"])):
        round_("measure", r, save=False)
        if time.monotonic() - start > budget:
            break


def cold(engine_name: str, ctx: EngineContext, task: dict[str, Any]) -> None:
    try:
        engine, times, table = coldstart.embedded(
            engine_name, ctx, task["text"], decode(task["binding"])
        )
    except Exception as ex:
        emit(event="error", message=f"{type(ex).__name__}: {ex}"[:2000])
        return
    emit(event="cold", rows=table.num_rows, version=engine.version(), **times)
    if task.get("save_dir"):  # outside the timed region
        save_dir = Path(task["save_dir"])
        save_dir.mkdir(parents=True, exist_ok=True)
        pq.write_table(engine.normalize_result(table), save_dir / "b0.parquet")
    engine.close()


def main() -> None:
    global _OUT
    init = json.loads(sys.argv[1])
    # Keep the protocol channel private: engines that print go to stderr.
    _OUT = os.fdopen(os.dup(1), "w")
    os.dup2(2, 1)
    signal.pthread_sigmask(signal.SIG_BLOCK, {signal.SIGUSR1})
    ep = init.get("endpoint")
    ctx = EngineContext(
        Path(init["workdir"]), init.get("config", {}), Endpoint(**ep) if ep else None
    )
    if "cold" in init:
        cold(init["engine"], ctx, init["cold"])
        return
    cls = registry.get(init["engine"])
    engine = cls()
    engine.open(ctx)
    emit(event="ready", pid=os.getpid(), version=engine.version())
    for line in sys.stdin:
        task = json.loads(line)
        if task["op"] == "exit":
            break
        try:
            run_task(engine, task)
            emit(event="done")
        except Exception as ex:  # report, keep the worker alive for the next query
            emit(
                event="error",
                message=f"{type(ex).__name__}: {ex}"[:2000],
                trace=traceback.format_exc()[-4000:],
            )
    engine.close()


if __name__ == "__main__":
    main()
