"""The whole engine contract. Keep it this small.

Every engine returns a fully materialized ``pyarrow.Table`` from ``run``:
- Arrow-native engines (ladybug, duckpgq, lance-csr) return their own Arrow output.
- Bolt engines (neo4j-*) use ``lb4j_bolt``, which decodes records into Arrow in
  Rust, so no engine pays a per-row Python loop inside the timed region.

Everything else (timing, warm-up, limits, server lifecycle, validation,
profiling) belongs in ``lb4j_bench.harness``, not here.
"""

from __future__ import annotations

from abc import ABC, abstractmethod
from collections.abc import Mapping
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, ClassVar, Literal

import pyarrow as pa

Dialect = Literal["cypher", "sql-pgq"]
Kind = Literal["embedded", "server"]


@dataclass(frozen=True)
class Endpoint:
    """Where a server engine listens; filled in by the harness after start-up."""

    uri: str
    user: str = ""
    password: str = ""
    database: str | None = None


@dataclass(frozen=True)
class EngineContext:
    workdir: Path  # engine-private directory (database files live here)
    config: Mapping[str, Any] = field(default_factory=dict)  # configs/engines/<name>.toml
    endpoint: Endpoint | None = None  # set only for kind == "server"


class Engine(ABC):
    name: ClassVar[str]
    dialect: ClassVar[Dialect]
    kind: ClassVar[Kind]
    # Query-override files of these engines apply when this engine has none (same language).
    override_fallbacks: ClassVar[tuple[str, ...]] = ()

    @abstractmethod
    def open(self, ctx: EngineContext) -> None:
        """Connect / open the database. Not timed, except in cold-start queries
        (mode = "cold", harness/coldstart.py), where import + open + first query is."""

    def prepare_params(self, params: Mapping[str, Any]) -> dict[str, Any]:
        """Convert parameters to what the engine expects. Called OUTSIDE the timed region."""
        return dict(params)

    @abstractmethod
    def run(self, query: str, params: Mapping[str, Any]) -> pa.Table:
        """Execute one query and return ALL rows. This is the timed call."""

    def normalize_result(self, table: pa.Table) -> pa.Table:
        """Result fix-ups for VALIDATION only (called outside timing, never timed)."""
        return table

    def close(self) -> None:  # noqa: B027 - optional hook, default no-op
        """Release resources. Not timed."""

    def version(self) -> str:
        """Engine version string, recorded with every result."""
        return "unknown"
