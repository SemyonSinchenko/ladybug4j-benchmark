"""Relate (embedded, in-memory Rust engine; Arrow IPC output).

The whole graph must fit in memory (no paging), so Relate is not part of the
spill groups. The Bolt server variant is `relate-bolt` (engines/relate_bolt.py).
"""

import json
from collections.abc import Mapping
from typing import Any

import pyarrow as pa
import relate

from lb4j_bench.engines.base import Engine, EngineContext


def _decode(v: Any) -> Any:
    if not isinstance(v, str) or not v.startswith('{"type":'):
        return v

    def walk(x: Any) -> Any:
        if isinstance(x, dict) and "type" in x and "value" in x:
            return [walk(i) for i in x["value"]] if x["type"] == "LIST" else x["value"]
        return x

    return walk(json.loads(v))


class Relate(Engine):
    name = "relate"
    dialect = "cypher"
    kind = "embedded"

    def open(self, ctx: EngineContext) -> None:
        self.db = relate.Database(str(ctx.workdir / "db"), read_only=True, create="must_exist")

    def run(self, query: str, params: Mapping[str, Any]) -> pa.Table:
        # execute_arrow returns Arrow IPC stream bytes; decoding them is ~free (no copy of
        # buffers beyond the IPC read) and stays inside the timed region for honesty.
        return pa.ipc.open_stream(self.db.execute_arrow(query, params)).read_all()

    def normalize_result(self, table: pa.Table) -> pa.Table:
        # execute_arrow encodes LIST values as typed JSON strings; decode for validation.
        for i, f in enumerate(table.schema):
            if pa.types.is_string(f.type):
                col = table.column(i).to_pylist()
                if any(isinstance(v, str) and v.startswith('{"type":"LIST"') for v in col):
                    table = table.set_column(i, f.name, pa.array([_decode(v) for v in col]))
        return table

    def close(self) -> None:
        self.db.close()

    def version(self) -> str:
        return relate.__version__
