"""Ladybug: CREATE NODE/REL TABLE + COPY FROM parquet."""

from pathlib import Path
from typing import Any

import ladybug

from lb4j_bench.datasets.schema import GraphSchema

TYPES = {
    "int64": "INT64",
    "int32": "INT32",
    "float64": "DOUBLE",
    "string": "STRING",
    "bool": "BOOLEAN",
    "date": "DATE",
    "timestamp": "TIMESTAMP",
    "string[]": "STRING[]",
}


def _type(t: str) -> str:
    return t.upper() if t.startswith("decimal(") else TYPES[t]


def _cols(cols: dict[str, str]) -> str:
    return ", ".join(f"{k} {_type(v)}" for k, v in cols.items())


def _source(src: Path, file: str, cols: dict[str, str], opts: dict[str, str]) -> str:
    """COPY source: the parquet file, or its CSV twin for DECIMAL tables (schema.py)."""
    if any(t.startswith("decimal(") for t in cols.values()):
        file, opts = str(Path(file).with_suffix(".csv")), {**opts, "header": "false"}
    o = f" ({', '.join(f'{k}={v}' for k, v in opts.items())})" if opts else ""
    return f"'{src / file}'{o}"


def build(schema: GraphSchema, src: Path, workdir: Path, cfg: dict[str, Any], **_: Any) -> None:
    db = ladybug.Database(str(workdir / "db"), **cfg.get("database", {}))
    conn = ladybug.Connection(db)
    for n in schema.nodes:
        conn.execute(f"CREATE NODE TABLE {n.label}({_cols(n.columns)}, PRIMARY KEY(id))")
        conn.execute(f"COPY {n.label} FROM {_source(src, n.file, n.columns, {})}")
    for type_, pairs in schema.edge_types().items():
        props = pairs[0].columns
        assert all(p.columns == props for p in pairs), f"{type_}: pairs differ in properties"
        ends = ", ".join(f"FROM {p.src} TO {p.dst}" for p in pairs)
        extra = f", {_cols(props)}" if props else ""
        conn.execute(f"CREATE REL TABLE {type_}({ends}{extra}, MANY_MANY)")
        for p in pairs:
            opts = {"from": f"'{p.src}'", "to": f"'{p.dst}'"} if len(pairs) > 1 else {}
            conn.execute(f"COPY {type_} FROM {_source(src, p.file, p.columns, opts)}")
    conn.close()
    db.close()
