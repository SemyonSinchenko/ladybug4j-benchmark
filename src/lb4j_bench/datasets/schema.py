"""Canonical dataset layout shared by every engine loader.

<root>/<dataset>/            e.g. data/canonical/snb-sf1
  schema.json                GraphSchema (below)
  nodes/<Label>.parquet      `id` (int64, unique within the label) + properties
  edges/<file>.parquet       `src`, `dst` (int64 ids) + properties
  params/<name>.parquet      optional pre-generated query parameters

A table with a decimal(p,s) column also has a header-less CSV twin next to its parquet
file (same rows and column order): Ladybug's COPY cannot read Parquet DECIMAL.

Node tables are concrete types (Post, Comment, City, ...). Abstract labels
(Message, Place, Organisation) are listed in `extra_labels`; engines with
multi-label nodes load them, others rewrite queries. A relationship type may
connect several (src, dst) label pairs; each pair is its own edge file.
"""

from __future__ import annotations

import json
from dataclasses import asdict, dataclass, field
from pathlib import Path

# Logical column types (mapped to engine types by loaders).
# int64 | int32 | float64 | decimal(p,s) | string | bool | date | timestamp | string[]
ColType = str


@dataclass(frozen=True)
class NodeTable:
    label: str
    file: str  # relative to dataset root
    columns: dict[str, ColType]  # includes "id"
    extra_labels: tuple[str, ...] = ()


@dataclass(frozen=True)
class EdgeTable:
    type: str
    src: str  # node label
    dst: str
    file: str
    columns: dict[str, ColType] = field(default_factory=dict)  # properties only


@dataclass(frozen=True)
class GraphSchema:
    name: str  # dataset family: lsqb | snb | finbench
    scale_factor: str
    nodes: tuple[NodeTable, ...]
    edges: tuple[EdgeTable, ...]

    def node(self, label: str) -> NodeTable:
        return next(n for n in self.nodes if n.label == label)

    def edge_types(self) -> dict[str, list[EdgeTable]]:
        out: dict[str, list[EdgeTable]] = {}
        for e in self.edges:
            out.setdefault(e.type, []).append(e)
        return out

    def save(self, root: Path) -> None:
        (root / "schema.json").write_text(json.dumps(asdict(self), indent=2))

    @staticmethod
    def load(root: Path) -> GraphSchema:
        d = json.loads((root / "schema.json").read_text())
        return GraphSchema(
            name=d["name"],
            scale_factor=d["scale_factor"],
            nodes=tuple(
                NodeTable(**{**n, "extra_labels": tuple(n["extra_labels"])}) for n in d["nodes"]
            ),
            edges=tuple(EdgeTable(**e) for e in d["edges"]),
        )
