"""lb4j-bench command line.

lb4j-bench data prepare snb 0.1 1          download + convert to canonical parquet
lb4j-bench setup  -e all -d lsqb-sf0.1     build engine databases (untimed)
lb4j-bench run    -e all -d lsqb-sf0.1 [-g lsqb] [-q q1]   full measurement
lb4j-bench one    -e ladybug -d snb-sf1 -q custom/fanout/f1 --pause   profiler entry
lb4j-bench report <run_id>                 results/summary/<run_id>.md
lb4j-bench env                             print the environment snapshot
"""

from __future__ import annotations

import argparse
import json
import time

from lb4j_bench.engines import registry
from lb4j_bench.harness.config import Paths


def _list(s: str | None, all_: list[str] | None = None) -> list[str] | None:
    if s is None:
        return None
    if s == "all" and all_ is not None:
        return all_
    return [x for x in s.split(",") if x]


def _suite(a: argparse.Namespace):
    from lb4j_bench.harness.orchestrator import Suite

    warm = {}
    if a.warmup_max is not None:
        warm["max_rounds"] = a.warmup_max
    if a.warmup_budget is not None:
        warm["budget_s"] = a.warmup_budget
    return Suite(
        rounds=a.rounds,
        warmup=warm,
        timeout_s=a.timeout,
        measure_budget_s=a.measure_budget,
        drop_caches=not a.no_drop_caches,
    )


def main() -> None:
    p = argparse.ArgumentParser(prog="lb4j-bench")
    sub = p.add_subparsers(dest="cmd", required=True)

    d = sub.add_parser("data")
    d.add_argument("action", choices=["prepare"])
    d.add_argument("family", choices=["lsqb", "snb", "finbench", "temporal"])
    d.add_argument("sf", nargs="+")
    d.add_argument("--force", action="store_true")

    s = sub.add_parser("setup")
    s.add_argument("-e", "--engines", default="all")
    s.add_argument("-d", "--datasets", required=True)
    s.add_argument("--profile", default="dev")
    s.add_argument("--force", action="store_true")

    for name in ("run", "one"):
        r = sub.add_parser(name)
        r.add_argument(
            "-e",
            "--engines" if name == "run" else "--engine",
            required=name == "one",
            default="all" if name == "run" else None,
        )
        r.add_argument("-d", "--datasets" if name == "run" else "--dataset", required=True)
        r.add_argument("-g", "--groups")
        r.add_argument("-q", "--queries", required=name == "one")
        r.add_argument("--profile", default="dev")
        r.add_argument("--run-id")
        r.add_argument("--rounds", type=int, default=5)
        r.add_argument("--timeout", type=float, default=300.0, help="per execution, seconds")
        r.add_argument("--measure-budget", type=float, default=300.0)
        r.add_argument("--warmup-max", type=int)
        r.add_argument("--warmup-budget", type=float)
        r.add_argument("--no-drop-caches", action="store_true")
        r.add_argument(
            "--bindings-from",
            help="comma-separated earlier run ids whose parameter bindings to reuse",
        )
        r.add_argument(
            "--pause",
            action="store_true",
            help="worker prints its PID and waits for SIGUSR1 before measuring",
        )

    rp = sub.add_parser("report")
    rp.add_argument("run_id")
    rp.add_argument("--engines", help="only these engines (e.g. the Bolt servers)")
    rp.add_argument("--suffix", help="report file name suffix: <run_id>-<suffix>.md")
    mp = sub.add_parser("merge", help="combine runs into one virtual run (for one report)")
    mp.add_argument("run_id", help="name of the merged run")
    mp.add_argument("sources", help="comma-separated run ids; earlier ones take precedence")
    pp = sub.add_parser("publish", help="export a run as JSON for the site (results/published)")
    pp.add_argument("run_id")
    pp.add_argument("--as", dest="name", help="published name (default: the run id)")
    sub.add_parser("env")

    a = p.parse_args()
    paths = Paths()

    if a.cmd == "data":
        from lb4j_bench.datasets.prepare import prepare

        for sf in a.sf:
            prepare(a.family, sf, paths.data, force=a.force)
    elif a.cmd == "setup":
        from lb4j_bench.harness.setup import build_db

        for ds in _list(a.datasets):
            for e in _list(a.engines, registry.names()):
                try:
                    build_db(paths, e, ds, a.profile, force=a.force)
                except Exception as ex:  # keep building the others
                    print(f"[setup] {e}/{ds}: FAILED {type(ex).__name__}: {ex}", flush=True)
    elif a.cmd in ("run", "one"):
        from lb4j_bench.harness.orchestrator import Run
        from lb4j_bench.report.aggregate import write_report

        engines = _list(a.engines, registry.names()) if a.cmd == "run" else [a.engine]
        datasets = _list(a.datasets) if a.cmd == "run" else [a.dataset]
        run_id = a.run_id or time.strftime("%Y%m%d-%H%M%S") + ("-one" if a.cmd == "one" else "")
        run = Run(
            paths,
            run_id,
            a.profile,
            engines,
            datasets,
            _list(a.groups),
            _list(a.queries),
            _suite(a),
            pause=a.pause,
            bindings_from=_list(a.bindings_from),
        )
        run.execute()
        out = paths.results / "summary" / f"{run_id}.md"
        write_report(run.dir, paths.queries, out)
        print(f"report: {out}")
    elif a.cmd == "report":
        from lb4j_bench.report.aggregate import write_report

        name = f"{a.run_id}-{a.suffix}" if a.suffix else a.run_id
        out = paths.results / "summary" / f"{name}.md"
        write_report(paths.results / "raw" / a.run_id, paths.queries, out, engines=_list(a.engines))
        print(f"report: {out}")
    elif a.cmd == "merge":
        from lb4j_bench.report.merge import merge_runs

        out_dir = merge_runs(paths.results / "raw", a.run_id, _list(a.sources))
        print(f"merged run: {out_dir}")
    elif a.cmd == "publish":
        from lb4j_bench.report.publish import publish

        out_dir = publish(
            paths.results / "raw", paths.queries, a.run_id, paths.results / "published",
            a.name or a.run_id,
        )  # fmt: skip
        print(f"published: {out_dir}")
    elif a.cmd == "env":
        from lb4j_bench.harness.envinfo import snapshot

        print(json.dumps(snapshot(paths.root), indent=2))
