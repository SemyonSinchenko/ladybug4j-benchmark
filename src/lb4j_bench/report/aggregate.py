"""Aggregate a run: validation + per-group tables.

Latency of a query = per measured round, the mean over its parameter bindings;
reported as median (p10-p90) over rounds. Validation compares every engine's
first-round outputs with the reference engine (default neo4j-community, the
official-implementation baseline) or, for LSQB, with LSQB's expected counts.
Geometric means vs the baseline only use queries where both engines are ok AND valid.
"""

from __future__ import annotations

import csv
import json
import math
import statistics
import tomllib
from collections import defaultdict
from pathlib import Path
from typing import Any

import pyarrow.parquet as pq

from lb4j_bench.harness.validate import compare, lsqb_expected

BASELINE = "neo4j-community"


def _read_jsonl(p: Path) -> list[dict[str, Any]]:
    return [json.loads(x) for x in p.read_text().splitlines()] if p.exists() else []


def _q(values: list[float], q: float) -> float:
    s = sorted(values)
    return s[min(len(s) - 1, max(0, round(q * (len(s) - 1))))]


def validate_run(run_dir: Path, queries_root: Path) -> dict[tuple, str]:
    status = {
        (r["dataset"], r["engine"], r["group"], r["query"]): r
        for r in _read_jsonl(run_dir / "status.jsonl")
    }
    meta = json.loads((run_dir / "run.json").read_text())
    engines = meta["engines"]
    expected = (
        lsqb_expected(queries_root / "lsqb" / "expected-output.csv")
        if (queries_root / "lsqb" / "expected-output.csv").exists()
        else {}
    )
    out: dict[tuple, str] = {}
    # merged runs (report/merge.py): pairs whose bindings differ cannot be validated
    differ = {(m["dataset"], m["engine"], m["query"]) for m in meta.get("bindings_mismatch", [])}
    keys = {(d, g, q) for d, _, g, q in status}
    for d, g, q in sorted(keys):
        ok = [e for e in engines if status.get((d, e, g, q), {}).get("status") == "ok"]
        outdir = lambda e, d=d, g=g, q=q: run_dir / "outputs" / d / e / g / q  # noqa: E731
        if g == "lsqb" and expected:
            sf = d.split("-sf")[1]
            want = expected.get((sf, q.lstrip("q")))
            for e in ok:
                if want is None:
                    out[(d, e, g, q)] = "unchecked"
                    continue
                t = pq.read_table(outdir(e) / "b0.parquet")
                got = t.column(0)[0].as_py() if t.num_rows == 1 and t.num_columns == 1 else None
                out[(d, e, g, q)] = (
                    "valid" if got == want else f"mismatch: {got} vs expected {want}"
                )
            continue
        # Explicit `[validate] reference = "<engine>"` in the query's toml (e.g. DECIMAL
        # queries Neo4j cannot express); else the baseline. If the reference did not
        # finish (timeout / oom / error), the others are "unchecked" -- never a silent
        # fallback to another engine.
        qtoml = queries_root / g / f"{q}.toml"
        want_ref = (
            tomllib.loads(qtoml.read_text()).get("validate", {}).get("reference")
            if qtoml.exists()
            else None
        )
        pref = want_ref or BASELINE
        ref = pref if pref in ok else None
        for e in ok:
            if ref is None or e == ref:
                out[(d, e, g, q)] = "reference" if e == ref else "unchecked"
                continue
            diffs = []
            for f in sorted(outdir(ref).glob("b*.parquet")):
                mine = outdir(e) / f.name
                if not mine.exists():
                    diffs.append(f"{f.stem}: missing")
                    continue
                d_ = compare(pq.read_table(mine), pq.read_table(f))
                if d_:
                    diffs.append(f"{f.stem}: {d_}")
            if (d, e, f"{g.replace('/', '__')}__{q}") in differ:
                out[(d, e, g, q)] = "unchecked (bindings differ from the reference run)"
                continue
            out[(d, e, g, q)] = "valid" if not diffs else f"mismatch vs {ref}: {diffs[0]}"
    return out


def summarize(run_dir: Path, queries_root: Path) -> list[dict[str, Any]]:
    events = _read_jsonl(run_dir / "events.jsonl")
    status = {
        (r["dataset"], r["engine"], r["group"], r["query"]): r
        for r in _read_jsonl(run_dir / "status.jsonl")
    }
    valid = validate_run(run_dir, queries_root)
    rounds: dict[tuple, dict[int, list[int]]] = defaultdict(lambda: defaultdict(list))
    cold: dict[tuple, int] = {}
    for ev in events:
        k = (ev["dataset"], ev["engine"], ev["group"], ev["query"])
        if ev["phase"] == "measure":
            rounds[k][ev["round"]].append(ev["wall_ns"])
        elif ev["round"] == 0:
            cold[k] = cold.get(k, 0) + ev["wall_ns"]
    rows = []
    for k, st in status.items():
        per_round = [statistics.fmean(v) / 1e6 for v in rounds[k].values()] if k in rounds else []
        rows.append(
            {
                "rounds_ms": per_round,
                "dataset": k[0],
                "engine": k[1],
                "group": k[2],
                "query": k[3],
                "status": st["status"],
                "validation": valid.get(k, ""),
                "median_ms": statistics.median(per_round) if per_round else None,
                "p10_ms": _q(per_round, 0.1) if per_round else None,
                "p90_ms": _q(per_round, 0.9) if per_round else None,
                "min_ms": min(per_round) if per_round else None,
                "max_ms": max(per_round) if per_round else None,
                "rounds": len(per_round),
                "warmup_execs": st.get("warmup", 0),
                "cold_ms": cold[k] / 1e6 if k in cold else None,
                "message": st.get("message", ""),
            }
        )
    return rows


def comparable(a: dict[str, Any] | None, b: dict[str, Any] | None) -> bool:
    """Both finished and neither result mismatches its reference (unchecked counts)."""
    return bool(
        a
        and b
        and a["status"] == b["status"] == "ok"
        and not a["validation"].startswith("mismatch")
        and not b["validation"].startswith("mismatch")
        and a["median_ms"]
        and b["median_ms"]
    )


def speedup(
    idx: dict[tuple, dict[str, Any]], dataset: str, group: str, queries: list[str], engine: str
) -> tuple[float | None, int]:
    """Geometric mean of baseline/engine median latency over comparable queries, and n."""
    ratios = []
    for q in queries:
        a, b = idx.get((dataset, engine, group, q)), idx.get((dataset, BASELINE, group, q))
        if comparable(a, b):
            ratios.append(b["median_ms"] / a["median_ms"])
    if not ratios:
        return None, 0
    return math.exp(statistics.fmean(map(math.log, ratios))), len(ratios)


def _fmt(r: dict[str, Any]) -> str:
    if r["status"] != "ok":
        return {"not_implemented": "n/i", "not_supported": "n/s"}.get(
            r["status"], r["status"].split("(")[0]
        )
    if r["validation"].startswith("mismatch"):
        return f"~~{r['median_ms']:.1f}~~ ✗"
    m = r["median_ms"]
    s = f"{m:.1f}" if m < 1000 else f"{m / 1000:.2f}s"
    return s + (" ?" if r["validation"].startswith("unchecked") else "")


def write_report(
    run_dir: Path, queries_root: Path, out_md: Path, engines: list[str] | None = None
) -> None:
    rows = summarize(run_dir, queries_root)
    meta = json.loads((run_dir / "run.json").read_text())
    with open(run_dir / "summary.csv", "w", newline="") as f:
        w = csv.DictWriter(
            f, fieldnames=[k for k in rows[0] if k != "rounds_ms"], extrasaction="ignore"
        )
        w.writeheader()
        w.writerows(rows)
    if engines:  # e.g. only the Bolt servers; validation still used every engine's outputs
        rows = [r for r in rows if r["engine"] in engines]
    engines = [e for e in meta["engines"] if not engines or e in engines]
    idx = {(r["dataset"], r["engine"], r["group"], r["query"]): r for r in rows}
    env = meta["env"]["host"]
    lines = [
        f"# Run `{meta['run_id']}`",
        "",
        f"- Host: {env.get('ec2_instance_type') or 'n/a'} — {env['cpu']}, {env['cpus']} CPUs, "
        f"{env['mem_gib']} GiB, {env['os']}, kernel {env['kernel']}",
        f"- Profile `{meta['profile']}`, limits `{meta['limits']}`",
        f"- Suite: {meta['suite']}",
        f"- Engine versions: {meta.get('engine_versions', {})}",
        f"- Git: {meta['env']['git']}",
        *(
            [
                f"- Merged from runs {list(meta['merged_from'])} (same bindings; per "
                f"dataset/engine source in run.json `owners`)",
            ]
            if meta.get("merged_from")
            else []
        ),
        "",
        "Cells: median latency in ms per query (mean over parameter bindings, median over "
        "measured rounds). `✗` = result differs from the reference (struck-through time is not "
        "comparable). `?` = unchecked (the reference engine produced no result). "
        "`n/i` = not implemented for that engine; `n/s` = engine lacks the capability "
        "(e.g. no out-of-core execution).",
        "",
    ]
    for d in meta["datasets"]:
        groups = sorted({r["group"] for r in rows if r["dataset"] == d})
        for g in groups:
            qs = sorted(
                {r["query"] for r in rows if r["dataset"] == d and r["group"] == g},
                key=lambda s: (len(s), s),
            )
            lines += [
                f"## {d} — {g}",
                "",
                "| query | " + " | ".join(engines) + " |",
                "|---|" + "---:|" * len(engines),
            ]
            for q in qs:
                cells = [_fmt(idx[(d, e, g, q)]) if (d, e, g, q) in idx else "" for e in engines]
                lines.append(f"| {q} | " + " | ".join(cells) + " |")
            gm = []
            for e in engines:
                x, n = speedup(idx, d, g, qs, e)
                gm.append(f"{x:.2f}× ({n})" if x else "–")
            lines += [f"| **speedup vs {BASELINE}** (geomean, n) | " + " | ".join(gm) + " |", ""]
    problems = [
        r
        for r in rows
        if r["status"] not in ("ok", "not_implemented", "not_supported")
        or r["validation"].startswith("mismatch")
    ]
    if problems:
        lines += [
            "## Failures and mismatches",
            "",
            "| dataset | engine | query | status | detail |",
            "|---|---|---|---|---|",
        ]
        for r in problems:
            detail = (r["message"] or r["validation"]).replace("|", "\\|").replace("\n", " ")[:200]
            lines.append(
                f"| {r['dataset']} | {r['engine']} | {r['group']}/{r['query']} | "
                f"{r['status']} | {detail} |"
            )
    out_md.parent.mkdir(parents=True, exist_ok=True)
    out_md.write_text("\n".join(lines) + "\n")
