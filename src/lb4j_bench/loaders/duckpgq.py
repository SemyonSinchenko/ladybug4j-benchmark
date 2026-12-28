"""DuckDB + DuckPGQ: one table per node label / edge file, union tables for abstract
labels (Message, Place, Organisation), and one property graph `g`.

Edge table names / PGQ edge labels: <Src>_<TYPE>_<Dst> (e.g. Comment_REPLY_OF_Post,
Message_HAS_TAG_Tag); node labels are table names.
"""

from itertools import product
from pathlib import Path
from typing import Any

import duckdb

from lb4j_bench.datasets.schema import GraphSchema


def build(schema: GraphSchema, src: Path, workdir: Path, cfg: dict[str, Any], **_: Any) -> None:
    con = duckdb.connect(str(workdir / "db.duckdb"), config=dict(cfg.get("settings", {})))
    con.execute("INSTALL duckpgq FROM community")
    con.execute("LOAD duckpgq")
    con.execute("SET active_grammar_extensions = ['duckpgq']")  # DuckDB 2.0: enable PGQ syntax
    vertex: list[str] = []
    for n in schema.nodes:
        con.execute(f"CREATE TABLE {n.label} AS SELECT * FROM read_parquet('{src / n.file}')")
        vertex.append(n.label)
    # abstract labels: union of member ids + common columns
    groups: dict[str, list[str]] = {}
    for n in schema.nodes:
        for g in n.extra_labels:
            groups.setdefault(g, []).append(n.label)
    for g, members in groups.items():
        common = [
            c
            for c in schema.node(members[0]).columns
            if all(c in schema.node(m).columns for m in members)
        ]
        cols = ", ".join(common)
        con.execute(
            f"CREATE TABLE {g} AS " + " UNION ALL ".join(f"SELECT {cols} FROM {m}" for m in members)
        )
        vertex.append(g)
    edge_defs: list[tuple[str, str, str]] = []  # (table, src_table, dst_table)
    for e in schema.edges:
        t = f"{e.src}_{e.type}_{e.dst}"
        con.execute(f"CREATE TABLE {t} AS SELECT * FROM read_parquet('{src / e.file}')")
        edge_defs.append((t, e.src, e.dst))
    # edges touching abstract labels: union of matching concrete pairs
    group_of = {m: [m, *[g for g, ms in groups.items() if m in ms]] for m in vertex}
    for type_, pairs in schema.edge_types().items():
        srcs = {s for p in pairs for s in group_of.get(p.src, [p.src])}
        dsts = {d for p in pairs for d in group_of.get(p.dst, [p.dst])}
        for s, d in product(sorted(srcs), sorted(dsts)):
            if s not in groups and d not in groups:
                continue
            members = [p for p in pairs if s in group_of[p.src] and d in group_of[p.dst]]
            if not members:
                continue
            props = members[0].columns
            if not all(p.columns == props for p in members):
                props = {}
            cols = ", ".join(["src", "dst", *props])
            t = f"{s}_{type_}_{d}"
            con.execute(
                f"CREATE TABLE {t} AS "
                + " UNION ALL ".join(f"SELECT {cols} FROM {p.src}_{type_}_{p.dst}" for p in members)
            )
            edge_defs.append((t, s, d))
    edges = ",\n  ".join(
        f"{t} SOURCE KEY (src) REFERENCES {s} (id) DESTINATION KEY (dst) REFERENCES {d} (id) "
        f"LABEL {t}"
        for t, s, d in edge_defs
    )
    con.execute(
        f"CREATE PROPERTY GRAPH g VERTEX TABLES ({', '.join(vertex)}) EDGE TABLES (\n  {edges}\n)"
    )
    con.execute("CHECKPOINT")
    con.close()
