# AGENTS.md

Rules for coding agents (and humans) working on this repository.

## Project goal

A **fair, reproducible graph-database benchmark**, in the spirit of
[prrao87/graph-benchmark](https://github.com/prrao87/graph-benchmark), with a
stricter harness and broader workloads.

### Engines under test

| Engine            | Role     |
|-------------------|----------|
| Neo4j Community   | baseline |
| Relate            | candidate (in-memory; not in spill groups): `relate` embedded (Arrow IPC) and `relate-bolt` (`relate serve --bolt`) |
| Ladybug           | candidate |
| DuckPGQ           | candidate |
| lance-csr         | candidate |
| NeuG              | candidate (alibaba/neug, embedded, published wheel; no DECIMAL, so not in `temporal` / `decimal`; in-memory, not in spill groups) |
| ladybug4j         | candidate (operator's columnar Java engine): `ladybug4j` embedded (JPype, Arrow) and `ladybug4j-bolt` (Bolt server), both with adaptive code generation (the engine default; the former `ladybug4j-eager` mode was retired) |

Project name `ladybug4j-benchmark`, package `lb4j_bench`, CLI `lb4j-bench`.

### Workloads (result groups)

Results are always reported **per group**, never only as a single total.

1. **LDBC LSQB**
2. **LDBC SNB** (Interactive) and **LDBC SNB BI**
3. **LDBC FinBench**
4. **Custom** (preferably run on the LDBC datasets above):
   - `fanout` — fan-out traversals
   - `histogram` — non-factorizable predicates across pattern
     (e.g. `a.age < c.age`, not just `count(a) × count(c)`)
   - `extend` — traversals starting from a single node
   - `strings` — regex, starts/ends-with, upper/lower, …
   - `math` — arithmetic on double and decimal
   - `datetime` — date / time functions on a large scan: extract, ISO day of week and
     week, truncate, timestamp to date, date differences, interval arithmetic, epoch
     conversion, window literals
   - `decimal` — exact DECIMAL arithmetic on a large scan of the temporal dataset's
     transfers (no time predicate, no path): the expression part of `temporal` on its own
   - `boolean` — complex nested / chained boolean predicates
   - `scan` — control for the expression groups: the same scans and 1-hop patterns with
     no expression (sum / min / max only), i.e. the scan price
   - `open` — control: cold start of the embedded engines (fresh process: import, open
     the database, first small query; Ladybug = 1x; `mode = "cold"`, harness/coldstart.py)
   - `sparse` — very selective filters (10%, 1%, 0.1%, 0.01%) on vertices
     and edges inside traversals
   - `triangles` — pure triangle counting
   - `degrees` — degree-like queries, 2-hop neighborhood counting
   - `cycles` — cyclic patterns beyond triangles: 4-cycles, rhombi, 4-cliques,
     two Persons with two common interest Tags
   - `frontier` — 2-hop expansion from 1, 10, 100 and 1000 start Persons
   - `factorization` — factorization challenge: 3- and 4-hop path counts, `a <> c`,
     sum/avg over paths, GROUP BY the start (a) or middle (b) node, a 3-star
   - `temporal` — data-heavy temporal / AML workload (time windows, risk
     scores, exact DECIMAL amounts, time-respecting paths of 2..4 hops), each
     query paired with a control without its time predicate; runs on its own
     generated dataset `temporal-sf{1,10}` (1M / 10M transfers, generator
     vendored from ladybug4j); engines without DECIMAL are "not implemented"
5. **Spilling** (only engines that support out-of-core execution; others are
   reported as "not supported", e.g. Relate), run under
   systemd scopes with memory limits intentionally *below* the working set:
   - `spill-join` — out-of-core join
   - `spill-planner` — e.g. `edges GROUP BY src COUNT(*) LEFT JOIN vertices`;
     must not fail by pre-allocating on an O(|E|) estimate when the real
     cardinality is O(|V|)
   - `spill-agg` — out-of-core aggregation
   - `spill-sort` — out-of-core sort

## Fairness rules (non-negotiable)

- **Measure only the engine.** Timed region = submit query → all rows
  materialized as a `pyarrow.Table`. Arrow-native engines return their own
  Arrow output; Bolt engines use the native `lb4j_bolt` client (Rust, no
  per-row Python). No Polars/Pandas conversion in the timed region.
- **Ingest is not measured** (for now); building databases is untimed setup.
- **Equal result semantics.** Every engine must return the same result for a
  query; correctness is checked against a reference (outside the timed region)
  before timings are accepted.
- **Proper warm-up.** JVM engines get an explicit warm-up phase (enough
  iterations for JIT to stabilize) before measurement; all engines get the
  same warm-up/measurement protocol, reported separately (cold vs. warm).
- **Same resources.** Same machine, same CPU/memory limits (systemd scopes /
  cgroups), same dataset scale factor, page cache state documented
  (dropped vs. warm) per run.
- **Report distributions**, not single numbers: N repetitions, median plus
  p10/p90 (or min/max); keep raw per-iteration timings.
- **Record the environment** with every result: engine versions, config,
  JVM flags, hardware, OS, dataset + scale factor, git commit of this repo.
- Engine-specific tuning is allowed only if documented in the engine's config
  in this repo and applied equally in spirit (e.g. "set memory to X GB").
- **No machine-tuned engine builds.** Engines run from published releases
  (wheels, tarballs, release binaries), or from the most conservative build if
  one must be built (e.g. x86-64-v3/AVX2 baseline, never `-march=native`) —
  and never built on the benchmark machine. The only exception is the
  harness's own client bridge `native/bolt-arrow`, which may be built on the
  benchmark machine with `-C target-cpu=native`. Record the build flags.
  Second exception (operator's decision): ladybug4j has no releases yet and is
  built from source at a pinned commit on the benchmark machine
  (`scripts/build-ladybug4j.sh`); javac output is CPU-independent bytecode, and
  the JDK is a published Temurin release. Record the commit (BUILD_INFO).
- **Bolt servers are also compared among themselves** (`report --engines
  neo4j-community,ladybug4j-bolt,relate-bolt --suffix bolt`), all through the
  same native client; Neo4j's session stays on 4.1, Relate gets 4.4 (it has no
  4.1), Ladybug4j 5.0 (Bolt 5 only).

## Profiler-friendliness

The harness must make it easy to attach profilers (async-profiler, JFR, perf,
py-spy, …):

- Ability to run a **single query** of a **single engine** in isolation.
- Ability to **loop** a query N times / for T seconds after warm-up.
- Optional **pause hook** (e.g. print PID and wait for a signal/key) before the
  measured phase.
- Pass-through for extra engine/JVM arguments (e.g. `-agentpath:...`).
- Profiler output goes to `profiles/` (gitignored).

## Repository layout

Full map: `.agents/memory/architecture-map.md` (keep it current).

| Path               | Purpose                                         | In git |
|--------------------|-------------------------------------------------|--------|
| `AGENTS.md`        | These rules (`CLAUDE.md` just imports it)       | yes    |
| `src/lb4j_bench/engines/` | Engine adapters — keep them SIMPLE       | yes    |
| `src/lb4j_bench/harness/` | Timing, isolation, servers, validation   | yes    |
| `native/bolt-arrow/` | `lb4j_bolt`: pyo3 + neo4rs Bolt → Arrow client | yes    |
| `queries/`, `configs/` | Query texts and engine/suite/limit configs  | yes    |
| `docs/`            | **Reserved for humans**                         | yes    |
| `site/`            | Results website (Docusaurus): templates, `build.py`, `site.toml`; `site/docs` is generated | yes |
| `results/published/` | Compact run JSON the site is built from (`lb4j-bench publish`) | yes |
| `.agents/memory/`  | Shared, small, durable agent notes              | yes    |
| `.local/agents/`   | Local agent scratch notes                       | no     |
| `.agent-shell/`    | Local harness transcripts                       | no     |
| `/data`, `/datasets`, `/servers`, `/results/raw`, `/profiles` | Generated artifacts | no |

## License

Dual-licensed: `Apache-2.0 OR WTFPL`, at the user's choice (`LICENSE`,
`LICENSE-APACHE`, `LICENSE-WTFPL`). New files need no per-file headers; if a
header is used, it must be `SPDX-License-Identifier: Apache-2.0 OR WTFPL`.
Do not add dependencies whose licenses are incompatible with Apache-2.0.

## Development

```bash
uv sync --all-extras                 # builds native/bolt-arrow via maturin
uv run pytest                        # Neo4j tests need LB4J_NEO4J_URI / _PASSWORD
uv run ruff check . && uv run ruff format .
cargo clippy --manifest-path native/bolt-arrow/Cargo.toml --release
```
After changing Rust code, rebuild with `uv sync --reinstall-package lb4j-bolt`.

Results site: `uv run lb4j-bench publish <run> --as <name>` writes `results/published/<name>/`;
`uv run site/build.py && (cd site && npm ci && npm run build)` builds it (gnuplot needed);
CI deploys it to GitHub Pages (`.github/workflows/site.yml`). Numbers come only from
`lb4j_bench.report` (publish); `site/build.py` formats and plots. See `site/README.md`.

## Agent working rules

- **Secrets:** never commit secrets, tokens, credentials, private hostnames,
  or personal data. `gitleaks` runs as the first pre-commit hook — do not
  bypass it (`--no-verify` is forbidden).
- **Git:** agents do not commit or push; commits are made and signed by the
  operator on the host. Read-only git commands are fine.
- **Large files:** datasets, engine databases, and raw results never go into
  git (pre-commit blocks files > 1 MB).
- **Memory:**
  - `.agents/memory/` — project-wide facts worth sharing (decisions and their
    *why*, gotchas). Keep it small; one fact per file; update the index in
    `.agents/memory/README.md`. No secrets or machine-specific details.
  - `.local/agents/` — anything local, experimental, or personal.
- **Engines stay simple:** engine adapters contain only open/load/run/close.
  Timing, warm-up, retries, limits, profiling, and validation belong in the
  harness. If an adapter needs more, extend the harness instead.
- **docs/ is for humans.** Agents do not put architecture notes, plans, or
  maps there — use `.agents/memory/` (shared) or `.local/agents/` (local).
- **Scope:** keep changes minimal and focused on the task; do not add engines,
  datasets, or query groups that are not listed above without asking.
- **Reproducibility first:** any new benchmark code must be runnable from a
  documented command and must record its environment (see Fairness rules).
- **Do not "fix" results:** if an engine fails, times out, or OOMs, record it
  as such — never silently drop or retry until it passes.
