"""lance-csr (embedded, Arrow-native Cypher over Lance datasets)."""

import json
from collections.abc import Mapping
from importlib.metadata import version
from typing import Any

import lance_csr
import pyarrow as pa

from lb4j_bench.engines.base import Engine, EngineContext


class LanceCsr(Engine):
    name = "lance-csr"
    dialect = "cypher"
    kind = "embedded"

    def open(self, ctx: EngineContext) -> None:
        graph = json.loads((ctx.workdir / "graph.json").read_text())  # written by the loader
        b = lance_csr.GraphConfig.builder()
        for n in graph["nodes"]:
            b = b.node_table(n["label"], n["pk"])
        for r in graph["rels"]:
            b = b.rel_table(r["type"], r["src"], r["dst"], "src", "dst", table=r["table"])
        opts = dict(ctx.config.get("engine", {}))
        self.engine = lance_csr.CypherEngine(
            b.build(),
            lance_csr.DirNamespace(str(ctx.workdir / "lance")),
            use_csr=bool(opts.pop("use_csr", True)),
            persist_csr=True,
            **opts,
        )

    def run(self, query: str, params: Mapping[str, Any]) -> pa.Table:
        return self.engine.execute(query, params)

    def version(self) -> str:
        return version("lance-csr")
