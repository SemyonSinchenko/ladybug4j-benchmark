"""Engine name -> class. Imports are lazy so each engine's extra is optional."""

from importlib import import_module

from lb4j_bench.engines.base import Engine

_ENGINES = {
    "neo4j-community": "lb4j_bench.engines.neo4j_community:Neo4jCommunity",
    "ladybug": "lb4j_bench.engines.ladybug:Ladybug",
    "duckpgq": "lb4j_bench.engines.duckpgq:DuckPGQ",
    "lance-csr": "lb4j_bench.engines.lance_csr:LanceCsr",
    "relate": "lb4j_bench.engines.relate:Relate",
    "relate-bolt": "lb4j_bench.engines.relate_bolt:RelateBolt",
    "ladybug4j": "lb4j_bench.engines.ladybug4j:Ladybug4j",
    "ladybug4j-eager": "lb4j_bench.engines.ladybug4j:Ladybug4jEager",
    "ladybug4j-bolt": "lb4j_bench.engines.ladybug4j_bolt:Ladybug4jBolt",
    "neug": "lb4j_bench.engines.neug:NeuG",
}


def names() -> list[str]:
    return list(_ENGINES)


def get(name: str) -> type[Engine]:
    module, cls = _ENGINES[name].split(":")
    return getattr(import_module(module), cls)
