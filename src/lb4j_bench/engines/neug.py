"""NeuG (alibaba/neug), embedded, Arrow output (`QueryResult.to_arrow`).

Kuzu-derived Cypher (one label per table, no multi-label nodes), like Ladybug, so Ladybug's
query overrides apply when NeuG has none. Embedded (AP) queries run single-threaded in this
release (NeuG's documentation); that is the engine as published, not a setting of ours.
"""

import datetime as dt
import re
from collections.abc import Mapping
from typing import Any

import neug
import pyarrow as pa
import pyarrow.compute as pc

from lb4j_bench.engines.base import Engine, EngineContext


class NeuG(Engine):
    name = "neug"
    dialect = "cypher"
    kind = "embedded"
    override_fallbacks = ("ladybug",)

    def open(self, ctx: EngineContext) -> None:
        # e.g. {buffer_strategy = "M_FULL", max_thread_num = 16} from configs/engines/neug.toml
        opts = dict(ctx.config.get("database", {}))
        self.db = neug.Database(str(ctx.workdir / "db"), mode="r", **opts)
        self.conn = self.db.connect()

    def run(self, query: str, params: Mapping[str, Any]) -> pa.Table:
        return self.conn.execute(query, "r", dict(params)).to_arrow()

    def normalize_result(self, table: pa.Table) -> pa.Table:
        # Validation only. NeuG's Arrow output (0.4.1) names unaliased columns with an internal
        # prefix ("_0_p.id" for p.id) and returns DATE values as timestamp[ms] at midnight (the
        # result carries no declared types): strip the prefix; a timestamp column whose values
        # are all at midnight is compared as DATE.
        names = [re.sub(r"^_\d+_", "", n) for n in table.column_names]
        table = table.rename_columns(names)
        for i, f in enumerate(table.schema):
            if pa.types.is_timestamp(f.type):
                col = table.column(i)
                vals = [v for v in col.to_pylist() if v is not None]
                if vals and all(v.time() == dt.time(0) for v in vals):
                    table = table.set_column(i, f.name, pc.cast(col, pa.date32()))
        return table

    def close(self) -> None:
        self.conn.close()
        self.db.close()

    def version(self) -> str:
        return neug.__version__
