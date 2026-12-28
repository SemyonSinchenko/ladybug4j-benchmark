"""DuckDB + DuckPGQ (embedded, Arrow-native, SQL/PGQ dialect)."""

from collections.abc import Mapping
from typing import Any

import duckdb
import pyarrow as pa

from lb4j_bench.engines.base import Engine, EngineContext


class DuckPGQ(Engine):
    name = "duckpgq"
    dialect = "sql-pgq"
    kind = "embedded"

    def open(self, ctx: EngineContext) -> None:
        # e.g. {memory_limit = "8GB", threads = 8} from configs/engines/duckpgq.toml
        settings = dict(ctx.config.get("settings", {}))
        self.con = duckdb.connect(str(ctx.workdir / "db.duckdb"), read_only=True, config=settings)
        self.con.execute("LOAD duckpgq").fetchall()  # installed once by the loader
        # DuckDB 2.0: enable PGQ syntax; results must be consumed before the next statement
        self.con.execute("SET active_grammar_extensions = ['duckpgq']").fetchall()

    def run(self, query: str, params: Mapping[str, Any]) -> pa.Table:
        # con.sql(...).to_arrow_table() avoids the extra copy of the DB-API path.
        return self.con.sql(query, params=params or None).to_arrow_table()

    def close(self) -> None:
        self.con.close()

    def version(self) -> str:
        ext = self.con.execute(
            "SELECT extension_version FROM duckdb_extensions() WHERE extension_name = 'duckpgq'"
        ).fetchall()
        return f"duckdb {duckdb.__version__}, duckpgq {ext[0][0] if ext else '?'}"
