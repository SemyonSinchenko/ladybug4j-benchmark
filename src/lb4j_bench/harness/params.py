"""Parameter bindings: generation (DuckDB over canonical parquet) and JSON transport.

Bindings are generated once per (query, dataset) by the orchestrator, recorded in the
run directory, and sent to workers as JSON with typed temporal values.
"""

from __future__ import annotations

import datetime as dt
import decimal
import re
from pathlib import Path
from typing import Any

import duckdb

from lb4j_bench.datasets.schema import GraphSchema


def generate(spec: dict[str, Any], canonical: Path) -> list[dict[str, Any]]:
    if not spec:
        return [{}]
    if "static" in spec:
        return [decode(b) for b in spec["static"]]
    schema = GraphSchema.load(canonical)
    files = {n.label: n.file for n in schema.nodes}
    files |= {f"{e.type}:{e.src}:{e.dst}": e.file for e in schema.edges}

    def repl(m: re.Match[str]) -> str:
        key = m.group(1)
        if key.startswith("params:"):
            return f"read_parquet('{canonical / 'params' / (key[7:] + '.parquet')}')"
        return f"read_parquet('{canonical / files[key]}')"

    sql = re.sub(r"\{([A-Za-z0-9_:\-]+)\}", repl, spec["sql"])
    con = duckdb.connect()
    con.execute("SET TimeZone = 'UTC'")
    tbl = con.sql(sql).to_arrow_table()
    rows = tbl.to_pylist()[: int(spec.get("count", len(tbl)))]
    if not rows:
        raise ValueError(f"parameter SQL returned no rows: {spec['sql']}")
    return rows


def encode(v: Any) -> Any:
    if isinstance(v, dt.datetime):
        return {"$datetime": v.replace(tzinfo=None).isoformat()}
    if isinstance(v, dt.date):
        return {"$date": v.isoformat()}
    if isinstance(v, decimal.Decimal):
        return float(v)
    if isinstance(v, dict):
        return {k: encode(x) for k, x in v.items()}
    if isinstance(v, list | tuple):
        return [encode(x) for x in v]
    return v


def decode(v: Any) -> Any:
    if isinstance(v, dict):
        if "$datetime" in v:
            return dt.datetime.fromisoformat(v["$datetime"])
        if "$date" in v:
            return dt.date.fromisoformat(v["$date"])
        return {k: decode(x) for k, x in v.items()}
    if isinstance(v, list):
        return [decode(x) for x in v]
    return v
