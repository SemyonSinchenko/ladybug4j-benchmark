"""Untimed database builders: canonical parquet -> engine-native storage.

One module per engine with `build(schema, src, workdir, cfg, ctx)`. Loaders may be
as involved as needed; engine adapters (lb4j_bench.engines) stay tiny.
"""

from importlib import import_module

_LOADERS = {
    "neo4j-community": "neo4j",
    "ladybug": "ladybug",
    "duckpgq": "duckpgq",
    "lance-csr": "lance_csr",
    "relate": "relate",
    "ladybug4j": "ladybug4j",
    "ladybug4j-eager": "ladybug4j",  # same database as ladybug4j
    "ladybug4j-bolt": "ladybug4j",  # same database as ladybug4j
    "relate-bolt": "relate",  # same database as relate
    "neug": "neug",
}


def get(engine: str):
    return import_module(f"lb4j_bench.loaders.{_LOADERS[engine]}").build
