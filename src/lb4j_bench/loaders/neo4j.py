"""Neo4j: parquet -> CSV (neo4j-admin headers) -> `neo4j-admin database import full`,
then a range index on `id` for every label (as in the official LDBC Neo4j impls).

Multi-label nodes get their abstract labels (Message:Post, Place:City, ...).
Timestamps load as DATETIME (UTC), as in the official LDBC Neo4j implementations.
"""

from __future__ import annotations

import shutil
from pathlib import Path
from typing import Any

import duckdb

from lb4j_bench.datasets.schema import GraphSchema
from lb4j_bench.harness.isolation import Limits
from lb4j_bench.harness.servers import Neo4jServer

TYPES = {
    "int64": "LONG",
    "int32": "INT",
    "float64": "DOUBLE",
    "string": "STRING",
    "bool": "BOOLEAN",
    "date": "DATE",
    "timestamp": "DATETIME",
    "string[]": "STRING[]",
}


def _select(cols: dict[str, str], rename: dict[str, str]) -> str:
    out = []
    for c, t in cols.items():
        expr = c
        if t == "timestamp":
            expr = f"strftime({c}, '%Y-%m-%dT%H:%M:%S.%gZ')"
        elif t == "string[]":
            expr = f"array_to_string({c}, ';')"
        out.append(f'{expr} AS "{rename.get(c, c)}"')
    return ", ".join(out)


def build(
    schema: GraphSchema,
    src: Path,
    workdir: Path,
    cfg: dict[str, Any],
    *,
    server: Neo4jServer,
    **_: Any,
) -> None:
    csv_dir = workdir / "import"
    shutil.rmtree(csv_dir, ignore_errors=True)
    csv_dir.mkdir(parents=True)
    con = duckdb.connect()
    con.execute("SET TimeZone = 'UTC'")

    def export(sql: str, header: list[str], name: str) -> str:
        data, head = csv_dir / f"{name}.csv", csv_dir / f"{name}.header.csv"
        head.write_text("|".join(header) + "\n")
        con.execute(
            f"COPY ({sql}) TO '{data}' (FORMAT csv, HEADER false, DELIMITER '|', QUOTE '\"', "
            "ESCAPE '\"')"
        )
        return f"{head},{data}"

    args = [
        "database",
        "import",
        "full",
        "neo4j",
        "--overwrite-destination=true",
        "--delimiter=|",
        "--array-delimiter=;",
        "--multiline-fields=true",
        '--quote="',
        f"--report-file={workdir / 'import.report'}",
    ]
    for n in schema.nodes:
        # Anonymous `:ID(<Label>)` for linking plus a typed `id` property: a named
        # `id:ID(...)` column would store the id as a STRING (default id-type), and
        # `--id-type=integer` rejects ids >= 2^56 (FinBench).
        header = [f":ID({n.label})", *[f"{c}:{TYPES[t]}" for c, t in n.columns.items()]]
        files = export(
            f"SELECT id AS \"__key\", {_select(n.columns, {})} FROM read_parquet('{src / n.file}')",
            header,
            n.label,
        )
        args.append(f"--nodes={':'.join([n.label, *n.extra_labels])}={files}")
    for e in schema.edges:
        header = [
            f":START_ID({e.src})",
            f":END_ID({e.dst})",
            *[f"{c}:{TYPES[t]}" for c, t in e.columns.items()],
        ]
        cols = {"src": "int64", "dst": "int64", **e.columns}
        files = export(
            f"SELECT {_select(cols, {})} FROM read_parquet('{src / e.file}')",
            header,
            f"{e.src}_{e.type}_{e.dst}",
        )
        args.append(f"--relationships={e.type}={files}")

    server.create_home()
    server.admin(*args)
    shutil.rmtree(csv_dir)

    from lb4j_bolt import BoltClient

    server.start(Limits())
    try:
        c = BoltClient(server.uri, "neo4j", "")
        labels = {n.label for n in schema.nodes} | {g for n in schema.nodes for g in n.extra_labels}
        for label in sorted(labels):
            c.execute(f"CREATE INDEX {label.lower()}_id IF NOT EXISTS FOR (n:{label}) ON (n.id)")
        c.execute("CALL db.awaitIndexes(3600)")
    finally:
        server.stop()
