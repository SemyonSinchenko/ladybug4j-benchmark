"""Relate (embedded, in-memory Rust engine; Arrow IPC output).

The whole graph must fit in memory (no paging), so Relate is not part of the
spill groups. A Bolt server variant (`relate serve --bolt`) is possible later;
it needs a neo4rs that speaks Bolt 4.4+ (see .agents/memory/architecture-map.md).
"""

from collections.abc import Mapping
from typing import Any

import pyarrow as pa
import relate

from lb4j_bench.engines.base import Engine, EngineContext


class Relate(Engine):
    name = "relate"
    dialect = "cypher"
    kind = "embedded"

    def open(self, ctx: EngineContext) -> None:
        self.db = relate.Database(str(ctx.workdir / "db"), read_only=True, create="must_exist")

    def run(self, query: str, params: Mapping[str, Any]) -> pa.Table:
        # execute_arrow returns Arrow IPC stream bytes; decoding them is ~free (no copy of
        # buffers beyond the IPC read) and stays inside the timed region for honesty.
        return pa.ipc.open_stream(self.db.execute_arrow(query, dict(params))).read_all()

    def close(self) -> None:
        self.db.close()

    def version(self) -> str:
        return relate.__version__
