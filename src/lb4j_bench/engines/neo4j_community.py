"""Neo4j Community (baseline). Server engine; Bolt via the native lb4j_bolt client."""

import datetime as dt
from collections.abc import Mapping
from typing import Any

import pyarrow as pa
from lb4j_bolt import BoltClient

from lb4j_bench.engines.base import Engine, EngineContext


class Neo4jCommunity(Engine):
    name = "neo4j-community"
    dialect = "cypher"
    kind = "server"

    def open(self, ctx: EngineContext) -> None:
        ep = ctx.endpoint
        assert ep is not None, "server engine needs an endpoint"
        # fetch_size = rows per Bolt PULL; neo4rs defaults to 200, which costs ~2x on large
        # results. Client-side only, so it does not tune the server.
        fetch_size = ctx.config.get("client", {}).get("fetch_size", 100_000)
        self.client = BoltClient(
            ep.uri, ep.user, ep.password, database=ep.database, fetch_size=fetch_size
        )

    def prepare_params(self, params: Mapping[str, Any]) -> dict[str, Any]:
        # Timestamps are stored as DATETIME (UTC); canonical params are naive UTC.
        def conv(v: Any) -> Any:
            if isinstance(v, dt.datetime) and v.tzinfo is None:
                return v.replace(tzinfo=dt.UTC)
            return v

        return {k: conv(v) for k, v in params.items()}

    def run(self, query: str, params: Mapping[str, Any]) -> pa.Table:
        return self.client.query_arrow(query, params)

    def version(self) -> str:
        row = self.client.query_arrow(
            "CALL dbms.components() YIELD versions RETURN versions[0] AS v"
        )
        return row.column("v")[0].as_py()
