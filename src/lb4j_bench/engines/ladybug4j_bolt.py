"""Ladybug4j Bolt server: the same engine and database as `ladybug4j`, over Bolt 5.

Same native client as Neo4j (lb4j_bolt); Ladybug4j speaks Bolt 5 only, so the client
offers 5.0 (RUN/PULL/RECORD and scalar encodings are as in Neo4j's 4.1 session).
"""

from collections.abc import Mapping
from typing import Any

import pyarrow as pa
from lb4j_bolt import BoltClient

from lb4j_bench.engines.base import Engine, EngineContext


class Ladybug4jBolt(Engine):
    name = "ladybug4j-bolt"
    dialect = "cypher"
    kind = "server"
    override_fallbacks = ("ladybug4j", "ladybug")

    def open(self, ctx: EngineContext) -> None:
        ep = ctx.endpoint
        assert ep is not None, "server engine needs an endpoint"
        fetch_size = ctx.config.get("client", {}).get("fetch_size", 100_000)
        self.client = BoltClient(ep.uri, "", "", fetch_size=fetch_size, bolt_version="5.0")
        self.commit = str(ctx.config.get("commit", ""))[:7]

    # Timestamps stay naive: Ladybug TIMESTAMP is zone-less (Bolt LocalDateTime).

    def run(self, query: str, params: Mapping[str, Any]) -> pa.Table:
        return self.client.query_arrow(query, params)

    def version(self) -> str:
        t = self.client.query_arrow(
            "CALL dbms.components() YIELD name, versions, edition RETURN name, versions, edition"
        )
        return f"{t.column('versions')[0].as_py()[0]} ({self.commit})"
