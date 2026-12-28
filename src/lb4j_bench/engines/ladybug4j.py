"""Ladybug4j, embedded: the JVM runs in-process through JPype; results are zero-copy Arrow.

Reads Ladybug databases (storage of Ladybug 0.22.1, see loaders/ladybug4j.py) and speaks
Ladybug's Cypher, so Ladybug's query overrides apply.
"""

import os
from collections.abc import Mapping
from typing import Any

import pyarrow as pa

from lb4j_bench.engines.base import Engine, EngineContext


class Ladybug4j(Engine):
    name = "ladybug4j"
    dialect = "cypher"
    kind = "embedded"
    override_fallbacks = ("ladybug",)

    def open(self, ctx: EngineContext) -> None:
        os.environ["JAVA_HOME"] = ctx.config["java_home"]  # JDK 25 of the build
        import ladybug4j

        self.l4j = ladybug4j
        jvm = ctx.config.get("jvm", {})
        # max_memory: process budget (heap + data budget), like the other engines' memory caps
        self.build_version = ladybug4j.start(**jvm)
        self.commit = str(ctx.config.get("commit", ""))[:7]
        self.codegen = str(ctx.config.get("database", {}).get("codegen", "default"))
        opts = dict(ctx.config.get("database", {}))
        if opts.pop("spill", False):
            opts["spill_dir"] = str(ctx.workdir / "spill")
        self.db = ladybug4j.Database(str(ctx.workdir / "db"), **opts)
        self.conn = ladybug4j.Connection(self.db)

    def run(self, query: str, params: Mapping[str, Any]) -> pa.Table:
        return self.conn.execute(query, params).get_as_arrow()

    def close(self) -> None:
        self.conn.close()
        self.db.close()

    def version(self) -> str:
        return f"{self.build_version} ({self.commit}, codegen {self.codegen})"


class Ladybug4jEager(Ladybug4j):
    """The same engine and database, compiling expression stages when a query is prepared."""

    name = "ladybug4j-eager"
    override_fallbacks = ("ladybug4j", "ladybug")
