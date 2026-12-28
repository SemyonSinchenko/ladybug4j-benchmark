"""The timed region: nothing but Engine.run() (which must fully materialize rows)."""

from __future__ import annotations

import time
from collections.abc import Mapping
from typing import Any

import pyarrow as pa

from lb4j_bench.engines.base import Engine


def timed_run(engine: Engine, query: str, params: Mapping[str, Any]) -> tuple[int, pa.Table]:
    t0 = time.perf_counter_ns()
    table = engine.run(query, params)
    t1 = time.perf_counter_ns()
    return t1 - t0, table
