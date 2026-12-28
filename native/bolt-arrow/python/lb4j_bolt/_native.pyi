from typing import Any

import pyarrow as pa

class BoltError(Exception): ...

class BoltClient:
    def __init__(
        self,
        uri: str,
        user: str,
        password: str,
        database: str | None = None,
        fetch_size: int | None = None,
        max_connections: int | None = None,
        bolt_version: str | None = None,  # None: 4.1/4.0; "4.4" or "5.0": only that
    ) -> None: ...
    def query_arrow(self, cypher: str, params: dict[str, Any] | None = None) -> pa.Table: ...
    def query_drain(self, cypher: str, params: dict[str, Any] | None = None) -> int: ...
    def execute(self, cypher: str, params: dict[str, Any] | None = None) -> None: ...
