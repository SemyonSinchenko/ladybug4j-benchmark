"""Ladybug (embedded, Arrow-native)."""

from collections.abc import Mapping
from typing import Any

import ladybug
import pyarrow as pa

from lb4j_bench.engines.base import Engine, EngineContext


class Ladybug(Engine):
    name = "ladybug"
    dialect = "cypher"
    kind = "embedded"

    def open(self, ctx: EngineContext) -> None:
        # e.g. {buffer_pool_size = ..., max_num_threads = ...} from configs/engines/ladybug.toml
        db_opts = dict(ctx.config.get("database", {}))
        self.db = ladybug.Database(str(ctx.workdir / "db"), read_only=True, **db_opts)
        self.conn = ladybug.Connection(self.db)

    def run(self, query: str, params: Mapping[str, Any]) -> pa.Table:
        return self.conn.execute(query, dict(params)).get_as_arrow()

    def close(self) -> None:
        self.conn.close()
        self.db.close()

    def version(self) -> str:
        return ladybug.__version__
