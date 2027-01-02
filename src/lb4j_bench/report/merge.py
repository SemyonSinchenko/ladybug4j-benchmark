"""Combine several runs into one virtual run directory, so one report covers them.

    lb4j-bench merge <name> <run1>,<run2>,...   -> results/raw/<name>/
    lb4j-bench report <name>

Precedence is per (dataset, engine, group, query): the first source run with a status for
it supplies that status, its timings and its outputs (symlinked; nothing is copied or
re-measured). So a later re-run of a few queries can be listed first.
Results stay comparable only when the runs used the same parameter bindings
(`run --bindings-from`); every merged query's bindings are checked, and pairs whose
bindings differ from the reference run's are listed in run.json
(`bindings_mismatch`) and reported as unchecked instead of validated.
Every source run's metadata (host, git, suite, profile, engine versions) is kept in
run.json under `merged_from`.
Results of retired engines (no longer in the engine registry, e.g. `ladybug4j-eager`) are
left out; the source runs keep them.
"""

from __future__ import annotations

import json
import os
import shutil
from pathlib import Path
from typing import Any

from lb4j_bench.engines import registry


def _jsonl(p: Path) -> list[dict[str, Any]]:
    return [json.loads(x) for x in p.read_text().splitlines()] if p.exists() else []


def merge_runs(raw: Path, name: str, sources: list[str]) -> Path:
    out = raw / name
    if out.exists():
        shutil.rmtree(out)
    out.mkdir(parents=True)
    metas = {s: json.loads((raw / s / "run.json").read_text()) for s in sources}

    known = set(registry.names())
    owner: dict[tuple[str, str, str, str], str] = {}  # (dataset, engine, group, query) -> run
    for s in sources:
        for r in _jsonl(raw / s / "status.jsonl"):
            if r["engine"] in known:
                owner.setdefault((r["dataset"], r["engine"], r["group"], r["query"]), s)

    def key(r: dict[str, Any]) -> tuple[str, str, str, str]:
        return (r["dataset"], r["engine"], r["group"], r["query"])

    for fname in ("status.jsonl", "events.jsonl"):
        with open(out / fname, "w") as f:
            for s in sources:
                for r in _jsonl(raw / s / fname):
                    if owner.get(key(r)) == s:
                        f.write(json.dumps(r) + "\n")

    for (ds, eng, grp, q), s in owner.items():
        src = raw / s / "outputs" / ds / eng / grp / q
        if src.exists():
            dst = out / "outputs" / ds / eng / grp / q
            dst.parent.mkdir(parents=True, exist_ok=True)
            # relative, so a merged run stays valid when results/ is copied elsewhere
            dst.symlink_to(os.path.relpath(src.resolve(), dst.parent.resolve()), True)

    # Bindings: per query, the reference is the run that owns neo4j-community's result (else
    # the first source); every other owner of that query must have identical bindings.
    mismatch = []
    datasets = sorted({k[0] for k in owner})
    for (ds, eng, grp, q), s in sorted(owner.items()):
        ref = owner.get((ds, "neo4j-community", grp, q), sources[0])
        stem = f"{grp.replace('/', '__')}__{q}"
        mine, theirs = raw / s / "bindings" / ds / f"{stem}.json", raw / ref / "bindings" / ds
        if (
            s != ref
            and mine.exists()
            and (theirs / mine.name).exists()
            and json.loads(mine.read_text()) != json.loads((theirs / mine.name).read_text())
        ):
            mismatch.append({"dataset": ds, "engine": eng, "query": stem, "run": s})
        if (theirs / f"{stem}.json").exists():
            (out / "bindings" / ds).mkdir(parents=True, exist_ok=True)
            shutil.copyfile(theirs / f"{stem}.json", out / "bindings" / ds / f"{stem}.json")

    order = registry.names()
    engines = sorted({k[1] for k in owner}, key=order.index)
    first = metas[sources[0]]
    meta = {
        **first,
        "run_id": name,
        "engines": engines,
        "datasets": [d for m in metas.values() for d in m["datasets"] if d in datasets],
        "engine_versions": {
            k[1]: metas[owner_run].get("engine_versions", {}).get(k[1])
            for k, owner_run in sorted(owner.items())
        },
        "merged_from": {
            s: {k: m.get(k) for k in ("profile", "suite", "limits", "env", "engines", "datasets")}
            for s, m in metas.items()
        },
        "owners": {"/".join(k): s for k, s in sorted(owner.items())},
        "bindings_mismatch": mismatch,
    }
    meta["datasets"] = list(dict.fromkeys(meta["datasets"]))
    (out / "run.json").write_text(json.dumps(meta, indent=2, default=str))
    return out
