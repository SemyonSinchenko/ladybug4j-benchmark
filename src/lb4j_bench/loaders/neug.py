"""NeuG: CREATE NODE/REL TABLE + COPY FROM parquet (official PARQUET extension).

NeuG has no DECIMAL type, so datasets with DECIMAL columns (temporal) are not loaded.
`INSTALL PARQUET` downloads the extension of the installed NeuG release once (untimed setup).
"""

from pathlib import Path
from typing import Any

import neug

from lb4j_bench.datasets.schema import GraphSchema

TYPES = {
    "int64": "INT64",
    "int32": "INT32",
    "float64": "DOUBLE",
    "string": "STRING",
    "bool": "BOOL",
    "date": "DATE",
    "timestamp": "TIMESTAMP",
    "string[]": "STRING[]",
}


def _cols(cols: dict[str, str]) -> str:
    bad = [k for k, v in cols.items() if v not in TYPES]
    if bad:
        raise ValueError(f"NeuG has no type for columns {bad} ({[cols[k] for k in bad]})")
    return ", ".join(f"{k} {TYPES[v]}" for k, v in cols.items())


def _source(src: Path, file: str, opts: dict[str, str]) -> str:
    o = f" ({', '.join(f'{k}={v}' for k, v in opts.items())})" if opts else ""
    return f"'{src / file}'{o}"


def build(schema: GraphSchema, src: Path, workdir: Path, cfg: dict[str, Any], **_: Any) -> None:
    db = neug.Database(str(workdir / "db"), mode="w")
    conn = db.connect()
    conn.execute("INSTALL PARQUET")
    conn.execute("LOAD PARQUET")
    for n in schema.nodes:
        conn.execute(f"CREATE NODE TABLE {n.label}({_cols(n.columns)}, PRIMARY KEY(id))")
        conn.execute(f"COPY {n.label} FROM {_source(src, n.file, {})}")
    for type_, pairs in schema.edge_types().items():
        props = pairs[0].columns
        assert all(p.columns == props for p in pairs), f"{type_}: pairs differ in properties"
        ends = ", ".join(f"FROM {p.src} TO {p.dst}" for p in pairs)
        extra = f", {_cols(props)}" if props else ""
        conn.execute(f"CREATE REL TABLE {type_}({ends}{extra})")
        for p in pairs:
            opts = {"from": f"'{p.src}'", "to": f"'{p.dst}'"} if len(pairs) > 1 else {}
            conn.execute(f"COPY {type_} FROM {_source(src, p.file, opts)}")
    conn.close()
    db.close()
