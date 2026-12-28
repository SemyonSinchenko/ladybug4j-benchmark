"""Untimed setup: build each engine's database for a dataset, then smoke-open it.

lb4j-bench setup --engines all --datasets lsqb-sf0.1 --profile dev
"""

from __future__ import annotations

import shutil
import time
from pathlib import Path

from lb4j_bench.datasets.schema import GraphSchema
from lb4j_bench.engines import registry
from lb4j_bench.engines.base import Endpoint, EngineContext
from lb4j_bench.harness.config import Paths, engine_config
from lb4j_bench.harness.isolation import Limits
from lb4j_bench.harness.servers import (
    Ladybug4jServer,
    Neo4jServer,
    RelateServer,
    relate_binary,
)
from lb4j_bench.loaders import get as get_loader


def neo4j_server(paths: Paths, cfg: dict, dataset: str) -> Neo4jServer:
    return Neo4jServer(cfg["version"], paths.servers, dataset, dict(cfg.get("neo4j_conf", {})))


def server_for(paths: Paths, engine: str, cfg: dict, dataset: str):
    """The server process behind a `kind == "server"` engine."""
    if engine == "neo4j-community":
        return neo4j_server(paths, cfg, dataset)
    if engine == "ladybug4j-bolt":
        install = paths.servers / "ladybug4j"
        return Ladybug4jServer(
            home=install / "server",
            java_home=install / "jdk",
            db_path=paths.engine_db(engine, dataset) / "db",
            log_file=install / "logs" / f"{dataset}.log",
            options=dict(cfg.get("database_options", {})),
            jvm_options=list(cfg.get("jvm_options", [])),
        )
    if engine == "relate-bolt":
        return RelateServer(
            binary=relate_binary(cfg["version"], paths.servers),
            db_path=paths.engine_db(engine, dataset) / "db",
            log_file=paths.servers / f"relate-{cfg['version']}" / "logs" / f"{dataset}.log",
            extra_args=[str(a) for a in cfg.get("serve_args", [])],
        )
    raise KeyError(f"no server for engine {engine!r}")


def build_db(paths: Paths, engine: str, dataset: str, profile: str, force: bool = False) -> float:
    """Returns build seconds (0 if reused)."""
    owner = Paths.SHARED_DB.get(engine)
    if owner:  # serves another engine's database: build that one, then smoke-test this one
        secs = build_db(paths, owner, dataset, profile, force)
        smoke(paths, engine, dataset, profile)
        print(f"[setup] {engine}/{dataset}: uses the {owner} database", flush=True)
        return secs
    workdir = paths.engine_db(engine, dataset)
    done = workdir / ".built"
    if done.exists() and not force:
        print(f"[setup] {engine}/{dataset}: exists", flush=True)
        return 0.0
    shutil.rmtree(workdir, ignore_errors=True)
    workdir.mkdir(parents=True)
    src = paths.canonical(dataset)
    schema = GraphSchema.load(src)
    cfg = engine_config(paths, engine, profile)
    extra: dict = {}
    if engine == "neo4j-community":
        extra["server"] = neo4j_server(paths, cfg, dataset)
    if engine == "relate":
        extra["relate_bin"] = relate_binary(cfg["version"], paths.servers)
    t0 = time.perf_counter()
    get_loader(engine)(schema, src, workdir, cfg, **extra)
    smoke(paths, engine, dataset, profile)  # also builds lazily-built indexes (lance-csr CSR)
    secs = time.perf_counter() - t0
    done.write_text(f"{secs:.1f}\n")
    print(f"[setup] {engine}/{dataset}: built in {secs:.1f}s", flush=True)
    return secs


def smoke(paths: Paths, engine: str, dataset: str, profile: str) -> None:
    cfg = engine_config(paths, engine, profile)
    cls = registry.get(engine)
    server = None
    endpoint = None
    if cls.kind == "server":
        server = server_for(paths, engine, cfg, dataset)
        server.start(Limits())
        endpoint = Endpoint(server.uri)
    try:
        e = cls()
        e.open(EngineContext(paths.engine_db(engine, dataset), cfg, endpoint))
        q = "SELECT 1 AS x" if cls.dialect == "sql-pgq" else "RETURN 1 AS x"
        assert e.run(q, {}).num_rows == 1
        e.close()
    finally:
        if server:
            server.stop()


def db_size(path: Path) -> int:
    return sum(f.stat().st_size for f in path.rglob("*") if f.is_file())
