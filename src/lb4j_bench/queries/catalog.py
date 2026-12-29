"""Query catalog: queries/<group...>/<id>.toml + texts.

    queries/lsqb/q1.toml            metadata (below)
    queries/lsqb/q1.cypher          default text for Cypher engines
    queries/lsqb/q1.sql             default text for SQL/PGQ engines (duckpgq)
    queries/lsqb/q1.ladybug.cypher  engine-specific override (dialect differences only)

Metadata (TOML):
    dataset = "lsqb"                # dataset family the query runs on
    title = "..."
    engines = ["duckpgq", ...]      # optional allow-list; others are recorded as
                                    # "not_supported" (e.g. no out-of-core execution)
    [not_implemented]               # optional: engine = "why it cannot be expressed
    lance-csr = "..."               # faithfully" (status not_implemented, not an error)
    [params]                        # optional; omitted = one empty binding
    sql = "SELECT ... FROM {Person}"  # DuckDB over canonical parquet; {Label} / {Type:Src:Dst}
                                    # / {params:name} expand to read_parquet(...)
    count = 5                       # number of bindings (rows) to take
    static = [{ k = 1 }]            # alternative: literal bindings
    mode = "cold"                   # optional: every round is a cold start in a fresh worker
                                    # process (embedded engines only); the timed value is
                                    # open + this query (harness/coldstart.py)
    [validate]
    expected = "lsqb"               # optional: check against LSQB expected counts
    unordered = true                # default true: compare as multisets of rows

The group of a query is its directory relative to queries/ (e.g. "custom/fanout").
"""

from __future__ import annotations

import tomllib
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any

EXT = {"cypher": "cypher", "sql-pgq": "sql"}


@dataclass(frozen=True)
class Query:
    group: str
    id: str
    dataset: str
    title: str
    dir: Path
    params: dict[str, Any] = field(default_factory=dict)
    validate: dict[str, Any] = field(default_factory=dict)
    timeout_s: float | None = None
    engines: tuple[str, ...] | None = None
    not_implemented: dict[str, str] = field(default_factory=dict)
    mode: str = "run"  # "run" (warm worker) | "cold" (open + first query, fresh process)

    @property
    def key(self) -> str:
        return f"{self.group}/{self.id}"

    def text_for(
        self, engine: str, dialect: str, fallbacks: tuple[str, ...] = ()
    ) -> tuple[str, str] | None:
        """(text, source file name) for an engine, or None if not implemented.

        `fallbacks`: engines whose overrides apply when this engine has none (same query
        language, e.g. ladybug4j reads Ladybug databases and speaks Ladybug's Cypher).
        """
        if engine in self.not_implemented:
            return None
        ext = EXT[dialect]
        chain = [engine, *fallbacks]
        for name in [*(f"{self.id}.{e}.{ext}" for e in chain), f"{self.id}.{ext}"]:
            p = self.dir / name
            if p.exists():
                return p.read_text(), name
        return None


def load_catalog(root: Path) -> list[Query]:
    out = []
    for meta in sorted(root.rglob("*.toml")):
        d = tomllib.loads(meta.read_text())
        group = str(meta.parent.relative_to(root))
        out.append(
            Query(
                group=group,
                id=meta.stem,
                dataset=d["dataset"],
                title=d.get("title", ""),
                dir=meta.parent,
                params=d.get("params", {}),
                validate=d.get("validate", {}),
                timeout_s=d.get("timeout_s"),
                engines=tuple(d["engines"]) if "engines" in d else None,
                not_implemented=d.get("not_implemented", {}),
                mode=d.get("mode", "run"),
            )
        )
    return out


def select(catalog: list[Query], groups: list[str] | None, ids: list[str] | None) -> list[Query]:
    def ok(q: Query) -> bool:
        g = groups is None or any(q.group == x or q.group.startswith(x + "/") for x in groups)
        i = ids is None or q.id in ids or q.key in ids
        return g and i

    return [q for q in catalog if ok(q)]
