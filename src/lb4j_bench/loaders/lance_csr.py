"""lance-csr: one Lance dataset per node label / edge file + graph.json for GraphConfig."""

import json
from pathlib import Path
from typing import Any

import lance
import pyarrow.parquet as pq

from lb4j_bench.datasets.schema import GraphSchema


def build(schema: GraphSchema, src: Path, workdir: Path, cfg: dict[str, Any], **_: Any) -> None:
    root = workdir / "lance"
    root.mkdir(parents=True, exist_ok=True)
    graph: dict[str, Any] = {"nodes": [], "rels": []}
    for n in schema.nodes:
        lance.write_dataset(pq.read_table(src / n.file), str(root / f"{n.label}.lance"))
        graph["nodes"].append({"label": n.label, "pk": "id"})
    for e in schema.edges:
        name = f"{e.src}_{e.type}_{e.dst}"
        lance.write_dataset(pq.read_table(src / e.file), str(root / f"{name}.lance"))
        graph["rels"].append({"type": e.type, "src": e.src, "dst": e.dst, "table": name})
    (workdir / "graph.json").write_text(json.dumps(graph, indent=2))
