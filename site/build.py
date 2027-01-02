# /// script
# requires-python = ">=3.11"
# dependencies = ["jinja2>=3.1"]
# ///
"""Generate the site's pages and plots from results/published (run: `uv run site/build.py`).

    results/published/<run>/run.json, <dataset>.json   (lb4j-bench publish)
    site/site.toml                                      engines, colors, run titles, groups
    site/templates/pages/*.md.j2   ->  site/docs/**.md          (Docusaurus pages)
    site/templates/plots/*.gp.j2   ->  site/docs/**/img/*.svg   (gnuplot, at build time)

No numbers are computed here beyond counting statuses and sorting: latencies, validation
and geometric means come from lb4j_bench.report (via publish). Needs gnuplot >= 5.4.
"""

from __future__ import annotations

import fnmatch
import json
import math
import os
import re
import shutil
import subprocess
import sys
import tempfile
import tomllib
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any

import jinja2

SITE = Path(__file__).resolve().parent
ROOT = SITE.parent
PUBLISHED = ROOT / "results" / "published"
QUERIES = ROOT / "queries"
DOCS = SITE / "docs"

# Status categories for coverage plots: (key, label, color). Status colors are the fixed
# status palette (never a series color); neutrals for "not run".
STATUS = [
    ("valid", "valid", "#0aac23"),
    ("unchecked", "unchecked", "#9c9c9c"),
    ("mismatch", "wrong result", "#dc3c3d"),
    ("differs", "documented difference", "#8a6fc4"),
    ("error", "error", "#f18a59"),
    ("timeout", "timeout", "#fbb315"),
    ("oom", "out of memory", "#7a1f1f"),
    ("n/a", "not implemented / not supported", "#dedede"),
]


# --------------------------------------------------------------------------- data


@dataclass
class Run:
    name: str
    title: str
    about: str
    meta: dict[str, Any]
    data: dict[str, dict[str, Any]] = field(default_factory=dict)  # dataset -> doc

    @property
    def datasets(self) -> list[str]:
        return [d for d in self.meta["datasets"] if d in self.data]


def sf_of(dataset: str) -> str:
    return dataset.rsplit("-sf", 1)[1]


def family_of(dataset: str) -> str:
    return dataset.rsplit("-sf", 1)[0]


def status_key(row: dict[str, Any]) -> str:
    s = row["status"]
    if s == "ok":
        v = row["validation"]
        if v.startswith("mismatch"):
            return "mismatch"
        if v.startswith("differs"):
            return "differs"
        return "unchecked" if v.startswith("unchecked") else "valid"
    if s in ("not_implemented", "not_supported"):
        return "n/a"
    if s.startswith("oom"):
        return "oom"
    if s.startswith("timeout"):
        return "timeout"
    return "error"


def load(cfg: dict[str, Any]) -> list[Run]:
    runs = []
    order = [r["name"] for r in cfg.get("runs", [])]
    info = {r["name"]: r for r in cfg.get("runs", [])}
    names = sorted(
        (p.name for p in PUBLISHED.iterdir() if (p / "run.json").exists()),
        key=lambda n: (order.index(n) if n in order else len(order), n),
    )
    for n in names:
        meta = json.loads((PUBLISHED / n / "run.json").read_text())
        r = Run(n, info.get(n, {}).get("title", n), info.get(n, {}).get("about", ""), meta)
        for d in meta["datasets"]:
            p = PUBLISHED / n / f"{d}.json"
            if p.exists():
                r.data[d] = json.loads(p.read_text())
        runs.append(r)
    return runs


# --------------------------------------------------------------------------- plots


class Plots:
    """Renders templates/plots/<kind>.gp.j2 to SVG with gnuplot (in parallel at the end)."""

    def __init__(
        self, env: jinja2.Environment, colors: dict[str, str], marks: dict[str, str] | None = None
    ):
        self.env = env
        self.colors = colors
        self.marks = marks or {}  # engine -> footnote marker on each of its results (site.toml)
        self.jobs: list[tuple[str, Path]] = []

    def _add(self, kind: str, out: Path, **ctx: Any) -> str:
        out.parent.mkdir(parents=True, exist_ok=True)
        script = self.env.get_template(f"{kind}.gp.j2").render(out=str(out), **ctx)
        self.jobs.append((script, out))
        return f"./img/{out.name}"

    def render_all(self) -> None:
        if not shutil.which("gnuplot"):
            sys.exit("gnuplot not found (apt install gnuplot-nox)")
        with tempfile.TemporaryDirectory() as tmp:

            def one(i_job: tuple[int, tuple[str, Path]]) -> None:
                i, (script, out) = i_job
                gp = Path(tmp) / f"{i}.gp"
                gp.write_text(script)
                r = subprocess.run(["gnuplot", str(gp)], capture_output=True, text=True)
                if r.returncode != 0 or not out.exists():
                    keep = out.with_suffix(".gp")
                    keep.write_text(script)
                    raise RuntimeError(f"gnuplot failed for {out} (script: {keep}):\n{r.stderr}")

            with ThreadPoolExecutor(max_workers=os.cpu_count() or 4) as pool:
                list(pool.map(one, enumerate(self.jobs)))
        print(f"[site] {len(self.jobs)} plots", flush=True)

    # Clustered bars anchored at 1x (log scale): categories on x, one bar per engine.
    def ratio_bars(
        self, out: Path, title: str, ylabel: str, cats: list[str],
        engines: list[str], values: dict[tuple[str, str], float | None],
    ) -> str:  # fmt: skip
        ne = max(1, len(engines))
        w = 0.8 / ne
        series = []
        vals = [v for v in values.values() if v]
        for j, e in enumerate(engines):
            pts = []
            for i, c in enumerate(cats):
                v = values.get((c, e))
                if v:
                    x = i + (j - (ne - 1) / 2) * w
                    pts.append((x, x - w / 2 * 0.9, x + w / 2 * 0.9, 1.0, v))
            series.append({"name": e, "color": self.colors[e], "points": pts})
        lo = min(vals + [1.0]) if vals else 0.1
        hi = max(vals + [1.0]) if vals else 10
        ymin = 10 ** math.floor(math.log10(lo) - 0.05)
        ymax = 10 ** math.ceil(math.log10(hi) + 0.05)
        return self._add(
            "ratio_bars", out, title=title, ylabel=ylabel, cats=cats, series=series,
            ymin=ymin, ymax=ymax, width=880,
            rotate=any(len(c) > 8 for c in cats) or len(cats) > 12,
        )  # fmt: skip

    # Median latency dots with p10-p90 whiskers, log scale; hollow = wrong result.
    def latency(
        self, out: Path, title: str, cats: list[str], engines: list[str],
        rows: dict[tuple[str, str], dict[str, Any]],
    ) -> str:  # fmt: skip
        ne = max(1, len(engines))
        w = 0.8 / ne
        series = []
        vals = []
        for j, e in enumerate(engines):
            ok, bad = [], []
            for i, c in enumerate(cats):
                r = rows.get((c, e))
                if r and r["status"] == "ok" and r["median_ms"]:
                    x = i + (j - (ne - 1) / 2) * w
                    p = (
                        x,
                        r["median_ms"],
                        r["p10_ms"] or r["median_ms"],
                        r["p90_ms"] or r["median_ms"],
                    )
                    vals += [p[2], p[3]]
                    (bad if status_key(r) in ("mismatch", "differs") else ok).append(p)
            series.append({"name": e, "color": self.colors[e], "ok": ok, "bad": bad})
        if not vals:
            return ""
        ymin = 10 ** math.floor(math.log10(min(vals)) - 0.05)
        ymax = 10 ** math.ceil(math.log10(max(vals)) + 0.05)
        return self._add(
            "latency", out, title=title, cats=cats, series=series, ymin=ymin, ymax=ymax,
            width=880, rotate=len(cats) > 14,
        )  # fmt: skip

    def latency_chunks(
        self, out: Path, title: str, cats: list[str], engines: list[str],
        rows: dict[tuple[str, str], dict[str, Any]],
    ) -> list[str]:  # fmt: skip
        """Split large groups into plots of at most ~64 dots, legible at page width."""
        per = max(3, 64 // max(1, len(engines)))
        n = math.ceil(len(cats) / per)
        size = math.ceil(len(cats) / n) if n else 0
        parts = [cats[i : i + size] for i in range(0, len(cats), size)] if cats else []
        out_paths = []
        for k, part in enumerate(parts):
            o = out if len(parts) == 1 else out.with_name(f"{out.stem}-{k + 1}{out.suffix}")
            t = title if len(parts) == 1 else f"{title} ({k + 1}/{len(parts)})"
            img = self.latency(o, t, part, engines, rows)
            if img:
                out_paths.append(img)
        return out_paths

    # Engines x groups; cell color = log2 speedup on a blue (faster) / red (slower) scale.
    def heatmap(
        self, out: Path, title: str, groups: list[str], engines: list[str],
        cell: dict[tuple[str, str], tuple], lmargin: int = 17,
    ) -> str:  # fmt: skip
        """`cell[(group, engine)]` = (geomean, n) or (geomean, n, geomean_t, n_t); a cell with
        geomean_t (timeouts counted as the limit) gets a `*`, explained by `timeout_note`; an
        engine with a `mark` in site.toml gets it on every cell (explained by `engine_note`)."""
        cells = []
        for i, g in enumerate(groups):
            for j, e in enumerate(engines):
                v, n, *t = cell.get((g, e), (None, 0))
                fill, ink = diverging(v)
                label = "–" if v is None else (f"{v:.3g}×" if v < 1000 else f"{v:.0f}×")
                sup = ("*" if t and t[0] else "") + (self.marks.get(e, "") if v else "")
                label += f"^{{{sup}}}" if sup else ""
                cells.append({"x": j, "y": len(groups) - 1 - i, "fill": fill, "ink": ink,
                              "label": label})  # fmt: skip
        longest = max((len(e) for e in engines), default=8)
        rmargin = max(6, round(0.8 * longest) - 3)  # the last column's label is rotated by 30°
        return self._add(
            "heatmap", out, title=title, groups=groups, engines=engines, cells=cells,
            lmargin=lmargin, rmargin=rmargin,
            width=max(560, 8 * len(title) + 12 * lmargin,  # room for the centered title
                      min(880, 70 + 6 * lmargin + 105 * len(engines))) + 8 * (rmargin - 6),
            height=60 + 7 * longest + 30 * len(groups),
        )  # fmt: skip

    # Horizontal stacked bars: query outcomes per engine.
    def coverage(
        self, out: Path, title: str, engines: list[str], counts: dict[str, Counter]
    ) -> str:
        bars = []
        for i, e in enumerate(engines):
            x0 = 0
            segs = []
            for k, _, color in STATUS:
                n = counts[e].get(k, 0)
                if n:
                    segs.append({"x0": x0, "x1": x0 + n, "color": color, "n": n})
                    x0 += n
            bars.append({"y": len(engines) - 1 - i, "name": e, "segs": segs})
        total = max((sum(c.values()) for c in counts.values()), default=1)
        return self._add(
            "coverage", out, title=title, bars=bars, total=total, status=STATUS,
            height=190 + 34 * len(engines),
        )  # fmt: skip

    # Per-query speedups vs the baseline, sorted: one line per engine.
    def scurve(
        self, out: Path, title: str, engines: list[str], ratios: dict[str, list[float]]
    ) -> str:
        series = []
        vals = []
        for e in engines:
            rs = sorted(ratios.get(e, []))
            if not rs:
                continue
            n = len(rs)
            pts = [((k + 0.5) / n * 100, r) for k, r in enumerate(rs)]
            vals += rs
            series.append({"name": e, "color": self.colors[e], "points": pts, "n": n})
        if not vals:
            return ""
        ymin = 10 ** math.floor(math.log10(min(vals + [1])) - 0.05)
        ymax = 10 ** math.ceil(math.log10(max(vals + [1])) + 0.05)
        return self._add("scurve", out, title=title, series=series, ymin=ymin, ymax=ymax)


def _hex(c: str) -> tuple[int, int, int]:
    return int(c[1:3], 16), int(c[3:5], 16), int(c[5:7], 16)


def _mix(a: str, b: str, t: float) -> str:
    ra, rb = _hex(a), _hex(b)
    return "#" + "".join(f"{round(x + (y - x) * t):02x}" for x, y in zip(ra, rb, strict=True))


def diverging(v: float | None) -> tuple[str, str]:
    """(fill, text ink) for a speedup: gray at 1x, blue arm faster, red arm slower (log2, +-64x)."""
    if v is None:
        return "#ffffff", "#9c9c9c"
    t = max(-1.0, min(1.0, math.log2(v) / 6))
    fill = _mix("#efefef", "#0f4a96" if t > 0 else "#a32223", abs(t))
    r, g, b = _hex(fill)
    lum = 0.2126 * r + 0.7152 * g + 0.0722 * b
    return fill, "#ffffff" if lum < 140 else "#191919"


# --------------------------------------------------------------------------- pages


def esc(s: Any) -> str:
    """Safe inside a CommonMark table cell."""
    s = re.sub(r"\s+", " ", str(s or ""))
    return s.replace("|", "\\|").replace("<", "&lt;").replace(">", "&gt;").replace("*", "\\*")


def fmt_ms(v: float | None) -> str:
    if v is None:
        return ""
    if v >= 1000:
        return f"{v / 1000:.2f} s"
    return f"{v:.3g} ms" if v < 100 else f"{v:.0f} ms"


def fmt_x(v: float | None, n: int | None = None) -> str:
    if v is None:
        return "–"
    s = f"{v:.2f}×" if v < 100 else f"{v:.0f}×"
    return f"{s} ({n})" if n is not None else s


def sp_cell(sp: dict[str, Any] | None) -> tuple:
    """A published speedup entry as a heatmap cell (see Plots.heatmap)."""
    sp = sp or {}
    return sp.get("geomean"), sp.get("n", 0), sp.get("geomean_t"), sp.get("n_t", 0)


def timeout_note(
    groups: list[str], engines: list[str], cell: dict[tuple[str, str], tuple], limit_s: float
) -> str:
    """Footnote for the `*` cells: the geomean if timeouts count as the time limit."""
    items = [
        f"{e} on {g.replace('custom/', '')} {fmt_x(c[2])} ({c[3]} vs {c[1]} queries)"
        for g in groups
        for e in engines
        if len(c := cell.get((g, e), (None, 0))) > 2 and c[2]
    ]
    if not items:
        return ""
    head = (
        f"<sup>*</sup> Counting a timeout as the {limit_s:g} s limit "
        "(a lower bound on the real time) instead of leaving the query out: "
    )
    return head + "; ".join(items) + "."


def engine_note(engines: list[str], eng_cfg: dict[str, dict[str, Any]]) -> str:
    """Footnotes for engines with a `mark` (site.toml), once per distinct marker."""
    seen: dict[str, str] = {}
    for e in engines:
        c = eng_cfg.get(e, {})
        if c.get("mark") and c.get("note"):
            seen.setdefault(c["mark"], c["note"])
    return "\n\n".join(f"<sup>{m}</sup> {n}" for m, n in seen.items())


def notes(*parts: str) -> str:
    return "\n\n".join(p for p in parts if p)


def x_star(c: tuple | dict[str, Any] | None) -> str:
    """Speedup table cell (a heatmap cell tuple or a published speedup entry); `*` marks a
    group whose timeout-counted geomean is given in the footnote (`timeout_note`)."""
    v, n, *t = sp_cell(c) if not isinstance(c, tuple) else c
    s = fmt_x(v, n) if n else "–"
    return s + ("<sup>*</sup>" if t and t[0] else "")


def cell(row: dict[str, Any] | None) -> str:
    """One latency table cell; symbols are explained on every page."""
    if row is None:
        return ""
    k = status_key(row)
    if k == "n/a":
        return "n/i" if row["status"] == "not_implemented" else "n/s"
    if k in ("error", "timeout", "oom"):
        return {"error": "error", "timeout": "timeout", "oom": "OOM"}[k]
    s = fmt_ms(row["median_ms"])
    if k == "mismatch":
        return f"~~{s}~~ ✗"
    if k == "differs":
        return f"~~{s}~~ ≠"
    return s + (" ?" if k == "unchecked" else "")


def group_sort(groups: set[str] | list[str], order: list[str]) -> list[str]:
    return sorted(groups, key=lambda g: (order.index(g) if g in order else len(order), g))


def query_sort(qs: set[str] | list[str]) -> list[str]:
    return sorted(qs, key=lambda s: (re.sub(r"\d+", "", s), int(re.sub(r"\D", "", s) or 0), s))


def readme(group: str) -> str:
    """queries/<group>/README.md without its H1, headings demoted below the page's H3."""
    p = QUERIES / group / "README.md"
    if not p.exists():
        return ""
    lines = p.read_text().splitlines()
    if lines and lines[0].startswith("# "):
        lines = lines[1:]
    return "\n".join(("##" + ln) if ln.startswith("#") else ln for ln in lines).strip()


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text.rstrip() + "\n")


def main() -> None:
    cfg = tomllib.loads((SITE / "site.toml").read_text())
    runs = load(cfg)
    if not runs:
        sys.exit(f"no published runs in {PUBLISHED}")
    baseline = cfg["baseline"]
    eng_cfg = {e["name"]: e for e in cfg["engines"]}
    present = {e for r in runs for e in r.meta["engines"]}
    engines = [e for e in eng_cfg if e in present] + sorted(present - set(eng_cfg))
    colors = {e: eng_cfg.get(e, {}).get("color", "#666666") for e in engines}
    bolt_only = set(cfg.get("bolt_page_only", []))
    main_engines = [e for e in engines if e not in bolt_only]  # everywhere but the Bolt page
    kinds: dict[str, str] = {}
    for r in runs:
        kinds.update(r.meta.get("engine_kinds", {}))
    group_order = list(cfg.get("groups", {}))

    if DOCS.exists():
        shutil.rmtree(DOCS)
    tpl = SITE / "templates"
    pages = jinja2.Environment(
        loader=jinja2.FileSystemLoader(tpl / "pages"),
        undefined=jinja2.StrictUndefined, trim_blocks=True, lstrip_blocks=True,
        keep_trailing_newline=True,
    )  # fmt: skip
    plots_env = jinja2.Environment(
        loader=jinja2.FileSystemLoader(tpl / "plots"),
        undefined=jinja2.StrictUndefined, trim_blocks=True, lstrip_blocks=True,
        keep_trailing_newline=True,
    )  # fmt: skip
    for env in (pages, plots_env):
        env.filters.update(esc=esc, ms=fmt_ms, x=fmt_x, xs=x_star, cell=cell, json=json.dumps)
        env.globals.update(colors=colors, baseline=baseline, kinds=kinds, bolt_only=bolt_only)
    pages.filters["view_link"] = lambda v: f"[{v[1]}](../{v[0]}/)"
    plots_env.filters["rgbint"] = lambda h: int(h.lstrip("#"), 16)
    marks = {e: c["mark"] for e, c in eng_cfg.items() if c.get("mark")}
    plots_env.filters["lab"] = lambda e: f"{e}{marks.get(e, '')}"  # legend / axis names
    pages.filters["lab"] = lambda e: f"{e}<sup>{marks[e]}</sup>" if e in marks else e
    plots = Plots(plots_env, colors, marks)

    repo = os.environ.get("GITHUB_REPOSITORY")
    server = os.environ.get("GITHUB_SERVER_URL", "https://github.com")
    limit_s = max((r.meta.get("suite", {}).get("timeout_s", 300) for r in runs), default=300)
    ctx_common = {
        "limit_s": limit_s,
        "engines": engines,
        "eng_cfg": eng_cfg,
        "runs": runs,
        "repo_url": f"{server}/{repo}" if repo else "",
        "groups_about": cfg.get("groups", {}),
        "status": STATUS,
    }

    # ---- overall (per scale factor, per engine subset) -------------------------------
    sfs: dict[str, dict[str, dict[str, Any]]] = {}  # sf -> group -> {engine: speedup}
    rows_by_sf: dict[str, list[dict[str, Any]]] = {}
    split: dict[str, set[str]] = {}  # sf -> groups published on more than one dataset
    own_scale = set(cfg.get("overall_exclude", []))  # dataset families not on the LDBC SF axis
    for r in runs:
        for d in r.datasets:
            if family_of(d) in own_scale:
                continue
            sf = sf_of(d)
            for g, sp in r.data[d]["speedups"].items():
                if g in sfs.setdefault(sf, {}):
                    split.setdefault(sf, set()).add(g)
                sfs[sf][g] = sp
            for row in r.data[d]["rows"]:
                rows_by_sf.setdefault(sf, []).append({**row, "dataset": d, "run": r.name})
    # A group published on several datasets of one SF (custom/math: SNB and FinBench) gets one
    # geomean over all its queries, recomputed from the rows with publish's rule.
    for sf, gs in split.items():
        idx = {(x["dataset"], x["engine"], x["group"], x["query"]): x for x in rows_by_sf[sf]}
        for g in gs:
            keys = sorted({(x["dataset"], g, x["query"])
                           for x in rows_by_sf[sf] if x["group"] == g})  # fmt: skip
            sfs[sf][g] = {}
            for e in engines:
                c = speedup_cell(idx, keys, e, baseline)
                sfs[sf][g][e] = {"geomean": c[0], "n": c[1]} | (
                    {"geomean_t": c[2], "n_t": c[3]} if len(c) > 2 else {}
                )
    sf_list = sorted(sfs, key=float)
    subsets = [
        ("all", "All engines", main_engines, 1),
        ("embedded", "Embedded engines", [e for e in engines if kinds.get(e) == "embedded"], 2),
        ("bolt", "Bolt servers", [e for e in engines if kinds.get(e) == "server"], 3),
    ]
    for slug, title, subset, pos in subsets:
        show = subset if baseline in subset else [baseline, *subset]
        others = [e for e in show if e != baseline]  # the baseline is the 1x reference line
        img = DOCS / "results" / "img"
        sections = []
        for sf in sf_list:
            groups = group_sort(sfs[sf], group_order)
            perf = [g for g in groups if not g.startswith("spill/")]
            spill = [g for g in groups if g.startswith("spill/")]
            cellv = {(g, e): sp_cell(sfs[sf][g].get(e)) for g in groups for e in show}
            rows = [x for x in rows_by_sf[sf] if x["engine"] in show]
            counts = {e: Counter(status_key(x) for x in rows if x["engine"] == e) for e in show}
            # per-query speedups for the S-curve (same rule as the geomeans: comparable pairs)
            base = {
                (x["dataset"], x["group"], x["query"]): x
                for x in rows_by_sf[sf]
                if x["engine"] == baseline
            }
            ratios: dict[str, list[float]] = {}
            for x in rows:
                b = base.get((x["dataset"], x["group"], x["query"]))
                if x["engine"] != baseline and b and comparable(x, b):
                    ratios.setdefault(x["engine"], []).append(b["median_ms"] / x["median_ms"])
            sec = {
                "sf": sf,
                "groups": perf,
                "spill_groups": spill,
                "cell": cellv,
                "counts": counts,
                "heatmap": plots.heatmap(
                    img / f"{slug}-sf{sf}-heatmap.svg",
                    f"Speedup vs {baseline}, SF {sf} (geometric mean per group)",
                    perf, show, cellv,
                ),
                "note": notes(timeout_note(perf + spill, show, cellv, limit_s),
                              engine_note(show, eng_cfg)),
                "bars": plots.ratio_bars(
                    img / f"{slug}-sf{sf}-bars.svg",
                    f"Speedup vs {baseline}, SF {sf} (log scale; the line at 1× is {baseline})",
                    "speedup (×)", perf, others,
                    {k: v[0] for k, v in cellv.items() if k[0] in perf},
                ),
                "coverage": plots.coverage(
                    img / f"{slug}-sf{sf}-coverage.svg",
                    f"Query outcomes, SF {sf} (all groups incl. spill)", show, counts,
                ),
                "scurve": plots.scurve(
                    img / f"{slug}-sf{sf}-scurve.svg",
                    f"Per-query speedup vs {baseline}, SF {sf}, sorted", show, ratios,
                ),
            }  # fmt: skip
            sections.append(sec)
        write(
            DOCS / "results" / f"{slug}.md",
            pages.get_template("overall.md.j2").render(
                slug=slug, title=title, pos=pos, show=show, sections=sections, **ctx_common
            ),
        )
    write(
        DOCS / "results" / "_category_.json",
        json.dumps({"label": "Overall results", "position": 4,
                    "link": {"type": "doc", "id": "results/all"}}),
    )  # fmt: skip

    # ---- per-run detail pages ---------------------------------------------------------
    for r in runs:
        img = DOCS / "runs" / "img"
        rengines = [e for e in main_engines if e in r.meta["engines"]]
        dsecs = []
        for d in r.datasets:
            doc = r.data[d]
            rows = {(x["group"], x["query"], x["engine"]): x for x in doc["rows"]}
            gsecs = []
            for g in group_sort({x["group"] for x in doc["rows"]}, group_order):
                qs = query_sort({x["query"] for x in doc["rows"] if x["group"] == g})
                cells = {(q, e): rows.get((g, q, e)) for q in qs for e in rengines}
                slug = f"{r.name}-{d}-{g.replace('/', '-')}"
                gsecs.append({
                    "group": g,
                    "queries": qs,
                    "rows": cells,
                    "speedups": doc["speedups"].get(g, {}),
                    "note": timeout_note(
                        [g], rengines,
                        {(g, e): sp_cell(doc["speedups"].get(g, {}).get(e)) for e in rengines},
                        limit_s,
                    ),
                    "plots": plots.latency_chunks(
                        img / f"{slug}.svg", f"{d} — {g}: median latency (p10–p90 whiskers)",
                        qs, rengines, {k: v for k, v in cells.items() if v},
                    ),
                })  # fmt: skip
            # first execution (cold) vs warm median, geomean per group and engine
            cw: dict[tuple[str, str], float | None] = {}
            for gs in gsecs:
                for e in rengines:
                    xs = [
                        x["cold_ms"] / x["median_ms"]
                        for q in gs["queries"]
                        if (x := gs["rows"].get((q, e)))
                        and x["status"] == "ok" and x["cold_ms"] and x["median_ms"]
                    ]  # fmt: skip
                    cw[(gs["group"], e)] = (
                        math.exp(sum(map(math.log, xs)) / len(xs)) if xs else None
                    )
            counts = {e: Counter(status_key(x) for x in doc["rows"] if x["engine"] == e)
                      for e in rengines}  # fmt: skip
            problems = [
                x
                for x in doc["rows"]
                if x["engine"] in rengines
                and status_key(x) in ("mismatch", "differs", "error", "timeout", "oom")
            ]
            dsecs.append({
                "dataset": d,
                "groups": gsecs,
                "coverage": plots.coverage(
                    img / f"{r.name}-{d}-coverage.svg", f"{d}: query outcomes", rengines, counts
                ),
                "coldwarm": plots.ratio_bars(
                    img / f"{r.name}-{d}-coldwarm.svg",
                    f"{d}: first execution / warm median (geometric mean per group)",
                    "cold / warm (×)", [gs["group"] for gs in gsecs], rengines, cw,
                ),
                "problems": problems,
            })  # fmt: skip
        write(
            DOCS / "runs" / f"{r.name}.md",
            pages.get_template("run.md.j2").render(
                run=r,
                pos=runs.index(r) + 2,
                rengines=rengines,
                datasets=dsecs,
                engine_notes=engine_note(rengines, eng_cfg),
                **ctx_common,
            ),
        )
    write(DOCS / "runs" / "index.md", pages.get_template("runs.md.j2").render(**ctx_common))
    write(
        DOCS / "runs" / "_category_.json",
        json.dumps({"label": "Runs (details)", "position": 5,
                    "link": {"type": "doc", "id": "runs/index"}}),
    )  # fmt: skip

    # ---- setup, instance, home -----------------------------------------------------------
    groups_all = group_sort({x["group"] for r in runs for d in r.data.values() for x in d["rows"]},
                            group_order)  # fmt: skip
    write(
        DOCS / "setup.md",
        pages.get_template("setup.md.j2").render(
            groups=groups_all, readme=readme, versions=versions(runs), **ctx_common
        ),
    )
    write(DOCS / "instance.md", pages.get_template("instance.md.j2").render(
        hosts=hosts(runs), **ctx_common))  # fmt: skip
    top = sf_list[-1]
    home_img = DOCS / "img"
    sections = home_sections(cfg.get("home_sections", []), runs, rows_by_sf[top], main_engines,
                             baseline, plots, home_img, top, limit_s, eng_cfg)  # fmt: skip
    write(
        DOCS / "index.md",
        pages.get_template("index.md.j2").render(
            sf=top,
            n_engines=len([e for e in main_engines if not eng_cfg.get(e, {}).get("mode_of")]),
            modes={p: [e for e in main_engines if eng_cfg.get(e, {}).get("mode_of") == p]
                   for p in main_engines
                   if any(eng_cfg.get(e, {}).get("mode_of") == p for e in main_engines)},
            sections=sections,
            engine_table=engine_table(eng_cfg, versions(runs)),
            temporal=home_temporal(
                cfg.get("home_temporal"), runs, main_engines, plots, home_img, limit_s, eng_cfg
            ),
            **ctx_common,
        ),
    )  # fmt: skip
    plots.render_all()
    print(f"[site] pages in {DOCS.relative_to(ROOT)}", flush=True)


def home_sections(
    secs: list[dict[str, Any]],
    runs: list[Run],
    sf_rows: list[dict[str, Any]],
    all_engines: list[str],
    baseline: str,
    plots: Plots,
    img: Path,
    sf: str,
    limit_s: float,
    eng_cfg: dict[str, dict[str, Any]],
) -> list[dict[str, Any]]:
    """Home-page heatmaps by workload shape (site.toml [[home_sections]]): a row = the queries
    of one group matching its patterns, over every dataset at this SF (or over one `run` /
    `dataset`, against the section's own `baseline`); its label carries the baseline's median
    latency over those queries (the row's typical size)."""
    out = []
    for sec in secs:
        rows, base_e, scale, engines = sf_rows, baseline, f"SF {sf}", all_engines
        if sec.get("dataset"):
            run = next((r for r in runs if r.name == sec.get("run")), None)
            doc = run.data.get(sec["dataset"]) if run else None
            if not doc:
                continue
            rows = [{**x, "dataset": sec["dataset"]} for x in doc["rows"]]
            base_e, scale = sec.get("baseline", baseline), sec["dataset"]
            ok = {x["engine"] for x in rows if x["status"] == "ok"}
            engines = [base_e] + [e for e in all_engines if e != base_e and e in ok]
        elif sec.get("baseline"):  # same data, own reference (e.g. cold start: embedded only)
            base_e = sec["baseline"]
            groups = {r["group"] for r in sec["rows"]}
            ok = {x["engine"] for x in rows if x["status"] == "ok" and x["group"] in groups}
            engines = [base_e] + [e for e in all_engines if e != base_e and e in ok]
        idx = {(x["dataset"], x["engine"], x["group"], x["query"]): x for x in rows}
        labels, cellv, used, plain = [], {}, set(), {}  # plain: cells by label without latency
        for row in sec["rows"]:
            pats = row.get("queries", ["*"])
            keys = sorted({(x["dataset"], x["group"], x["query"]) for x in rows
                           if x["group"] == row["group"]
                           and any(fnmatch.fnmatchcase(x["query"], p) for p in pats)})  # fmt: skip
            if not keys:
                continue
            ms = sorted(b["median_ms"] for k in keys
                        if (b := idx.get((k[0], base_e, k[1], k[2])))
                        and _latency_or_limit(b) and b["status"] == "ok")  # fmt: skip
            typ = f" · {fmt_ms(ms[len(ms) // 2])}" if ms else ""
            label = f"{row['label']}{typ}"
            labels.append(label)
            used.add(row["group"])
            for e in engines:
                cellv[(label, e)] = plain[(row["label"], e)] = speedup_cell(idx, keys, e, base_e)
        if not labels:
            continue
        out.append({
            **sec,
            "groups": sorted(used),
            "baseline": base_e,
            "scale": scale,
            "heatmap": plots.heatmap(
                img / f"home-{scale.replace(' ', '').lower()}-{sec['key']}-heatmap.svg",
                f"{sec['title']}: speedup vs {base_e}, {scale}", labels, engines, cellv,
                lmargin=max(17, 3 + max(map(len, labels))),
            ),
            "note": notes(timeout_note([k[0] for k in plain if k[1] == engines[0]], engines,
                                       plain, limit_s),
                          engine_note(engines, eng_cfg)),
        })  # fmt: skip
    return out


def home_temporal(
    hc: dict[str, Any] | None,
    runs: list[Run],
    engines: list[str],
    plots: Plots,
    img: Path,
    limit_s: float,
    eng_cfg: dict[str, dict[str, Any]],
) -> dict[str, Any] | None:
    """Heatmap of query families x engines, relative to hc["baseline"] (see site.toml)."""
    if not hc:
        return None
    run = next((r for r in runs if r.name == hc["run"]), None)
    data = run.data.get(hc["dataset"]) if run else None
    if not data:
        return None
    base_e = hc["baseline"]
    rows = {(x["engine"], x["query"]): x for x in data["rows"]
            if x["group"] == hc.get("group", "custom/temporal")}  # fmt: skip
    shown = [base_e] + [
        e for e in engines
        if e != base_e and any(x["engine"] == e and x["status"] == "ok" for x in data["rows"])
    ]  # fmt: skip
    queries = sorted({q for _, q in rows})
    labels, cellv = [], {}
    for row in hc["rows"]:
        qs = [q for q in queries if any(fnmatch.fnmatchcase(q, p) for p in row["queries"])]
        labels.append(row["label"])
        for e in shown:
            g, n = geomean([ratio(rows.get((e, q)), rows.get((base_e, q))) for q in qs])
            gt, nt = geomean([ratio(rows.get((e, q)), rows.get((base_e, q)), True) for q in qs])
            cellv[(row["label"], e)] = (g, n, gt, nt) if gt and nt > n else (g, n)
    return {
        "dataset": hc["dataset"],
        "baseline": base_e,
        "run": hc["run"],
        "heatmap": plots.heatmap(
            img / f"home-{hc['dataset']}-heatmap.svg",
            f"Temporal / AML: speedup vs {base_e}, {hc['dataset']}",
            labels,
            shown,
            cellv,
            lmargin=max(17, 3 + max(map(len, labels))),
        ),
        "note": notes(timeout_note(labels, shown, cellv, limit_s), engine_note(shown, eng_cfg)),
    }


def comparable(a: dict[str, Any], b: dict[str, Any]) -> bool:
    """Same rule as lb4j_bench.report.aggregate.comparable (kept in sync by hand)."""
    return bool(
        a["status"] == b["status"] == "ok"
        and not a["validation"].startswith(("mismatch", "differs"))
        and not b["validation"].startswith(("mismatch", "differs"))
        and a["median_ms"]
        and b["median_ms"]
    )


def _latency_or_limit(r: dict[str, Any] | None) -> float | None:
    """Same rule as lb4j_bench.report.aggregate.latency_or_limit (kept in sync by hand)."""
    if not r:
        return None
    if r["status"] == "timeout":
        return r["timeout_s"] * 1000 if r.get("timeout_s") else None
    if r["status"] == "ok" and not r["validation"].startswith(("mismatch", "differs")):
        return r["median_ms"] or None
    return None


def ratio(a: dict[str, Any] | None, b: dict[str, Any] | None, count_timeouts: bool = False
          ) -> float | None:  # fmt: skip
    """Same rule as lb4j_bench.report.aggregate.ratio: speedup b/a of one query, or None."""
    if not count_timeouts:
        return b["median_ms"] / a["median_ms"] if a and b and comparable(a, b) else None
    ta, tb = _latency_or_limit(a), _latency_or_limit(b)
    if ta and tb and not (a["status"] == b["status"] == "timeout"):  # type: ignore[index]
        return tb / ta
    return None


def geomean(xs: list[float | None]) -> tuple[float | None, int]:
    v = [x for x in xs if x is not None]
    return (math.exp(sum(map(math.log, v)) / len(v)) if v else None), len(v)


def speedup_cell(
    idx: dict[tuple, dict[str, Any]], keys: list[tuple[str, str, str]], e: str, base_e: str
) -> tuple:
    """Heatmap cell of engine `e` over (dataset, group, query) keys: (geomean, n) of base_e / e,
    plus (geomean_t, n_t) when counting timeouts adds queries (same rule as publish)."""
    g, n = geomean([ratio(idx.get((*k[:1], e, *k[1:])), idx.get((*k[:1], base_e, *k[1:])))
                    for k in keys])  # fmt: skip
    gt, nt = geomean([ratio(idx.get((*k[:1], e, *k[1:])), idx.get((*k[:1], base_e, *k[1:])), True)
                      for k in keys])  # fmt: skip
    return (g, n, gt, nt) if gt and nt > n else (g, n)


def versions(runs: list[Run]) -> dict[str, str]:
    out: dict[str, str] = {}
    for r in runs:
        for e, v in r.meta.get("engine_versions", {}).items():
            out.setdefault(e, v)
    return out


def engine_table(eng_cfg: dict[str, dict[str, Any]], vers: dict[str, str]) -> list[dict[str, Any]]:
    """Home-page engine table: engines with a `repo` in site.toml, in its order."""
    out = []
    for name, c in eng_cfg.items():
        if not c.get("repo"):
            continue
        v = vers.get(name) or ""
        commit = m.group(1) if (m := re.search(r"\(([0-9a-f]{7,})", v)) else "?"
        out.append({
            "name": name, "repo": c["repo"], "license": c.get("license", ""),
            "language": c.get("language", ""), "type": c.get("type", ""),
            "version": "–" if c.get("unreleased") else (v or "–"),
            "note": c.get("table_note", "").replace("{commit}", f"`{commit}`"),
        })  # fmt: skip
    return out


def hosts(runs: list[Run]) -> list[dict[str, Any]]:
    """Distinct (profile, host, limits, suite) combinations across runs and their sources."""
    seen: dict[str, dict[str, Any]] = {}
    for r in runs:
        srcs = r.meta.get("merged_from") or {r.meta["run_id"]: r.meta}
        for sid, m in srcs.items():
            key = json.dumps([m.get("profile"), m["env"]["host"], m.get("limits"), m.get("suite")],
                             sort_keys=True)  # fmt: skip
            h = seen.setdefault(key, {"profile": m.get("profile"), "env": m["env"],
                                      "limits": m.get("limits"), "suite": m.get("suite"),
                                      "runs": [], "configs": {}})  # fmt: skip
            h["runs"].append(f"{r.name} ← {sid}")
            for e in m.get("engines", []):
                if e in r.meta.get("engine_config", {}):
                    h["configs"].setdefault(e, r.meta["engine_config"][e])
    return list(seen.values())


if __name__ == "__main__":
    main()
