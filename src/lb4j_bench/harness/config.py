"""Engine config = configs/engines/<engine>.toml deep-merged with the machine profile
(configs/profiles/<profile>.toml, section [<engine>])."""

from __future__ import annotations

import copy
import tomllib
from dataclasses import dataclass
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parents[3]


def _merge(a: dict[str, Any], b: dict[str, Any]) -> dict[str, Any]:
    out = copy.deepcopy(a)
    for k, v in b.items():
        out[k] = _merge(out[k], v) if isinstance(v, dict) and isinstance(out.get(k), dict) else v
    return out


@dataclass(frozen=True)
class Paths:
    root: Path = ROOT

    @property
    def configs(self) -> Path:
        return self.root / "configs"

    @property
    def data(self) -> Path:
        return self.root / "data"

    @property
    def queries(self) -> Path:
        return self.root / "queries"

    @property
    def servers(self) -> Path:
        return self.root / "servers"

    @property
    def results(self) -> Path:
        return self.root / "results"

    def canonical(self, dataset: str) -> Path:
        return self.data / "canonical" / dataset

    # Engines that serve another engine's database (same storage, different front end).
    SHARED_DB = {
        "ladybug4j-eager": "ladybug4j",
        "ladybug4j-bolt": "ladybug4j",
        "relate-bolt": "relate",
    }

    def engine_db(self, engine: str, dataset: str) -> Path:
        return self.data / "engines" / self.SHARED_DB.get(engine, engine) / dataset


def load_profile(paths: Paths, profile: str) -> dict[str, Any]:
    return tomllib.loads((paths.configs / "profiles" / f"{profile}.toml").read_text())


def _expand(v: Any, subst: dict[str, str]) -> Any:
    """`{servers}` / `{root}` / `{data}` in string values -> absolute paths."""
    if isinstance(v, str):
        for k, path in subst.items():
            v = v.replace("{" + k + "}", path)
        return v
    if isinstance(v, dict):
        return {k: _expand(x, subst) for k, x in v.items()}
    if isinstance(v, list):
        return [_expand(x, subst) for x in v]
    return v


def engine_config(paths: Paths, engine: str, profile: str) -> dict[str, Any]:
    base = tomllib.loads((paths.configs / "engines" / f"{engine}.toml").read_text())
    cfg = _merge(base, load_profile(paths, profile).get(engine, {}))
    subst = {"servers": str(paths.servers), "root": str(paths.root), "data": str(paths.data)}
    return _expand(cfg, subst)
