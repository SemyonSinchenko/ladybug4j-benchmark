"""Bolt client backed by neo4rs (Rust) that returns ``pyarrow.Table``.

Records are decoded and assembled into Arrow columns in Rust with the GIL
released, so Bolt engines pay no per-row Python cost, matching engines that
produce Arrow natively.

Result columns are ordered by name (neo4rs does not keep RETURN order); an
empty result is a table with no columns. Supported column types: Boolean,
Integer, Float, String, Date, LocalDateTime, DateTime. Graph entities, lists,
and maps raise ``BoltError``; return scalar properties instead.
"""

from lb4j_bolt._native import BoltClient, BoltError

__all__ = ["BoltClient", "BoltError"]
