"""Cold start: open a database from nothing and answer one query (queries with mode = "cold").

Every round starts from a fresh process, so nothing (JIT, caches inside the engine, a loaded
graph) carries over between rounds. The OS page cache does carry over: round 0 is a warm-up
that reads the files once (and saves the result for validation), so the measured rounds time
the engine's own open work, not the disk.

Embedded engines only (operator's decision): queries in mode "cold" list them in
`engines = [...]`; server engines are recorded as not_supported.

Timed value (`wall_ns`) = `open_ns` + `query_ns`, in a fresh worker process: import of the
engine module (and its native library), `Engine.open` (a JVM engine starts its JVM here),
then the first query, all rows materialized. The Python interpreter and pyarrow are already
loaded (the same for everyone); `prepare_params` is not timed (as in warm runs).
"""

from __future__ import annotations

import time
from typing import Any

from lb4j_bench.engines import registry
from lb4j_bench.engines.base import Engine, EngineContext


def embedded(
    engine_name: str, ctx: EngineContext, text: str, params: dict[str, Any]
) -> tuple[Engine, dict[str, Any], Any]:
    """Run in a fresh worker process. Returns (engine, timings, result table)."""
    t0 = time.perf_counter_ns()
    engine = registry.get(engine_name)()
    engine.open(ctx)
    t1 = time.perf_counter_ns()
    prepared = engine.prepare_params(params)  # not timed (as in warm runs)
    t2 = time.perf_counter_ns()
    table = engine.run(text, prepared)
    t3 = time.perf_counter_ns()
    open_ns, query_ns = t1 - t0, t3 - t2
    return engine, {"open_ns": open_ns, "query_ns": query_ns, "wall_ns": open_ns + query_ns}, table
