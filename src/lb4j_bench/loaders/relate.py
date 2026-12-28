"""Relate: `relate import` (published release binary) from the canonical parquet.

Multi-label nodes get their abstract labels (Message:Post, Place:City, ...).
Relate's Parquet reader does not take list<string> columns, so node tables with
list columns are handed over as CSV (`;`-separated arrays, neo4j-admin headers).
"""

import subprocess
from pathlib import Path
from typing import Any

import duckdb

from lb4j_bench.datasets.schema import GraphSchema

CSV_TYPES = {
    "int64": "int",
    "int32": "int",
    "float64": "float",
    "string": "string",
    "bool": "boolean",
    "date": "date",
    "timestamp": "localdatetime",
    "string[]": "string[]",
}


def _as_csv(n, src: Path, out: Path) -> str:
    out.mkdir(parents=True, exist_ok=True)
    f = out / f"{n.label}.csv"
    header = [
        f"id:ID({n.label})" if c == "id" else f"{c}:{CSV_TYPES[t]}" for c, t in n.columns.items()
    ]
    sel = ", ".join(
        f"array_to_string({c}, ';') AS {c}"
        if t == "string[]"
        else f"strftime({c}, '%Y-%m-%dT%H:%M:%S.%g') AS {c}"
        if t == "timestamp"
        else c
        for c, t in n.columns.items()
    )
    con = duckdb.connect()
    con.execute(
        f"COPY (SELECT {sel} FROM read_parquet('{src / n.file}')) TO '{f}' "
        "(FORMAT csv, HEADER false, DELIMITER '|', QUOTE '\"', ESCAPE '\"')"
    )
    body = f.read_text()
    f.write_text("|".join(header) + "\n" + body)
    return str(f)


def build(
    schema: GraphSchema,
    src: Path,
    workdir: Path,
    cfg: dict[str, Any],
    *,
    relate_bin: Path,
    **_: Any,
) -> None:
    args = [str(relate_bin), "import", "--database", str(workdir / "db"), "--json"]
    for n in schema.nodes:
        tag = ":".join([*n.extra_labels, n.label])
        if "string[]" in n.columns.values():
            args += ["--nodes", f"{tag}={_as_csv(n, src, workdir / 'import')}"]
            continue
        cols = [f"id:ID({n.label})=id", *[c for c in n.columns if c != "id"]]
        args += ["--nodes", f"{tag}={{{'; '.join(cols)}}},{src / n.file}"]
    for e in schema.edges:
        cols = [f":START_ID({e.src})=src", f":END_ID({e.dst})=dst", *e.columns]
        args += ["--relationships", f"{e.type}={{{'; '.join(cols)}}},{src / e.file}"]
    r = subprocess.run(args, capture_output=True, text=True)
    if r.returncode != 0:
        raise RuntimeError(
            f"relate import failed (rc={r.returncode}): "
            f"{(r.stdout or '')[-1500:]} {(r.stderr or '')[-1500:]}"
        )
