"""Publish a run as compact JSON for the static site (results/published/<name>/).

    run.json        metadata: profile, suite, limits, host env, engine versions / kinds /
                    configs, datasets, query titles, sources of a merged run
    <dataset>.json  one row per (engine, group, query): status, validation, latency stats
                    (median, p10, p90, min, max, every measured round, cold), and the
                    per-group geometric-mean speedups vs the baseline (plus geomean_t / n_t
                    when timeouts counted as the time limit add queries)

Everything is computed by report/aggregate.py (the same numbers as the markdown reports);
the site builder (site/build.py) only formats and plots. Raw outputs stay in results/raw.
"""

from __future__ import annotations

import json
import shutil
from pathlib import Path
from typing import Any

from lb4j_bench.engines import registry
from lb4j_bench.queries.catalog import load_catalog
from lb4j_bench.report.aggregate import BASELINE, speedup, summarize

_ROW_KEYS = (
    "engine", "group", "query", "status", "validation", "median_ms", "p10_ms", "p90_ms",
    "min_ms", "max_ms", "rounds_ms", "cold_ms", "warmup_execs", "message", "timeout_s",
)  # fmt: skip


def _r(v: Any) -> Any:
    if isinstance(v, float):
        return float(f"{v:.4g}")
    if isinstance(v, list):
        return [_r(x) for x in v]
    return v


def _env(meta: dict[str, Any]) -> dict[str, Any]:
    return {k: meta[k] for k in ("profile", "suite", "limits", "env") if k in meta}


def publish(raw: Path, queries_root: Path, run_id: str, out_root: Path, name: str) -> Path:
    run_dir = raw / run_id
    meta = json.loads((run_dir / "run.json").read_text())
    titles = {q.key: q.title for q in load_catalog(queries_root)}
    # only queries still in the catalog: a retired query (deleted from queries/) is not published
    rows = [r for r in summarize(run_dir, queries_root) if f"{r['group']}/{r['query']}" in titles]
    out = out_root / name
    if out.exists():
        shutil.rmtree(out)
    out.mkdir(parents=True)
    engines = meta["engines"]
    configs = dict(meta.get("engine_config", {}))
    for src in meta.get("merged_from", {}):  # a merged run.json keeps only its first source's
        p = raw / src / "run.json"
        if p.exists():
            for e, c in json.loads(p.read_text()).get("engine_config", {}).items():
                configs.setdefault(e, c)
    used = {f"{r['group']}/{r['query']}" for r in rows}
    run = {
        "name": name,
        "run_id": run_id,
        "baseline": BASELINE,
        "engines": engines,
        "engine_kinds": {e: registry.get(e).kind for e in engines},
        "engine_versions": meta.get("engine_versions", {}),
        "datasets": meta["datasets"],
        **_env(meta),
        "engine_config": {e: configs[e] for e in engines if e in configs},
        "started": meta.get("started"),
        "finished": meta.get("finished"),
        "merged_from": {k: _env(v) | {"engines": v.get("engines", [])}
                        for k, v in meta.get("merged_from", {}).items()},
        "queries": {k: titles.get(k, "") for k in sorted(used)},
    }  # fmt: skip
    (out / "run.json").write_text(json.dumps(run, indent=1, default=str) + "\n")
    idx = {(r["dataset"], r["engine"], r["group"], r["query"]): r for r in rows}
    for d in meta["datasets"]:
        mine = [r for r in rows if r["dataset"] == d]
        groups: dict[str, list[str]] = {}
        for r in mine:
            groups.setdefault(r["group"], [])
            if r["query"] not in groups[r["group"]]:
                groups[r["group"]].append(r["query"])
        speedups = {}
        for g, qs in sorted(groups.items()):
            speedups[g] = {}
            for e in engines:
                x, n = speedup(idx, d, g, qs, e)
                speedups[g][e] = {"geomean": _r(x), "n": n}
                xt, nt = speedup(idx, d, g, qs, e, count_timeouts=True)
                if xt and nt > n:  # timeouts counted as the time limit (a footnote on the site)
                    speedups[g][e] |= {"geomean_t": _r(xt), "n_t": nt}
        doc = {
            "dataset": d,
            "speedups": speedups,
            "rows": [
                {k: _r(r[k]) if k != "message" else (r[k] or "")[:400] for k in _ROW_KEYS}
                for r in sorted(mine, key=lambda r: (r["group"], r["query"], r["engine"]))
            ],
        }
        (out / f"{d}.json").write_text(json.dumps(doc, separators=(",", ":")) + "\n")
    return out
