"""Ladybug4j: the same Ladybug database as loaders/ladybug.py, written by the Ladybug
release that Ladybug4j reads (`writer_version`; 0.22.1 = storage version 49).

The writer runs in a private venv with that published `ladybug` wheel, so the main
environment keeps the Ladybug version under test. Untimed, like every loader.
"""

import json
import subprocess
from pathlib import Path
from typing import Any

import lb4j_bench
from lb4j_bench.datasets.schema import GraphSchema

_CODE = """
import json, sys
from pathlib import Path
sys.path.insert(0, sys.argv[1])
from lb4j_bench.datasets.schema import GraphSchema
from lb4j_bench.loaders.ladybug import build
import ladybug
assert ladybug.__version__ == sys.argv[5], ladybug.__version__
src = Path(sys.argv[2])
build(GraphSchema.load(src), src, Path(sys.argv[3]), json.loads(sys.argv[4]))
"""


def writer_python(cfg: dict[str, Any]) -> Path:
    version, venv = cfg["writer_version"], Path(cfg["writer_venv"])
    py = venv / "bin" / "python"
    if not py.exists():
        subprocess.run(["uv", "venv", "-q", "-p", "3.13", str(venv)], check=True)
        subprocess.run(
            ["uv", "pip", "install", "-q", "-p", str(py), f"ladybug=={version}"], check=True
        )
    return py


def build(schema: GraphSchema, src: Path, workdir: Path, cfg: dict[str, Any], **_: Any) -> None:
    py = writer_python(cfg)
    pkg_root = Path(lb4j_bench.__file__).resolve().parents[1]
    writer_cfg = {"database": cfg.get("writer_database", {})}
    subprocess.run(
        [
            str(py),
            "-I",
            "-c",
            _CODE,
            str(pkg_root),
            str(src),
            str(workdir),
            json.dumps(writer_cfg),
            cfg["writer_version"],
        ],
        check=True,
    )
