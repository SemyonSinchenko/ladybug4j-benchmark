"""lance-csr (embedded, Arrow-native Cypher over Lance datasets)."""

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
        # TODO(datasets): build GraphConfig (node/rel tables) from the canonical dataset
        # schema; datasets are Lance dirs under ctx.workdir.
        graph_config: lance_csr.GraphConfig = ctx.config["graph_config"]
        self.engine = lance_csr.CypherEngine(
            graph_config,
            lance_csr.DirNamespace(str(ctx.workdir / "lance")),
            use_csr=bool(ctx.config.get("use_csr", True)),
            persist_csr="load",
        )

    def run(self, query: str, params: Mapping[str, Any]) -> pa.Table:
        return self.engine.execute(query, dict(params))

    def version(self) -> str:
        return version("lance-csr")
