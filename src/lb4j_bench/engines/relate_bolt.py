"""Relate Bolt server (`relate serve --bolt`): same release and database as `relate`.

Same native client as Neo4j (lb4j_bolt). Relate speaks Bolt 4.4 / 5.4 only, so the
client offers 4.4 (messages and value encodings as in Neo4j's 4.1 session).
"""

from collections.abc import Mapping
from typing import Any

import pyarrow as pa
from lb4j_bolt import BoltClient

from lb4j_bench.engines.base import Engine, EngineContext


class RelateBolt(Engine):
    name = "relate-bolt"
    dialect = "cypher"
    kind = "server"
    override_fallbacks = ("relate",)

    def open(self, ctx: EngineContext) -> None:
        ep = ctx.endpoint
        assert ep is not None, "server engine needs an endpoint"
        fetch_size = ctx.config.get("client", {}).get("fetch_size", 100_000)
        self.client = BoltClient(ep.uri, "", "", fetch_size=fetch_size, bolt_version="4.4")

    # Parameters stay naive, as for embedded Relate (timestamps were imported zone-less).

    def run(self, query: str, params: Mapping[str, Any]) -> pa.Table:
        return self.client.query_arrow(query, params)

    def version(self) -> str:
        t = self.client.query_arrow(
            "CALL dbms.components() YIELD name, versions "
            "WITH name, versions WHERE name = 'Relate' RETURN versions[0] AS v"
        )
        return t.column("v")[0].as_py()
