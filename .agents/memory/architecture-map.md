# Architecture map

Status: skeleton exists; engines + native Bolt client implemented, harness
modules are docstring stubs. Update this file when the structure changes; it is
the single source of truth for "where does X live".

Naming: repo/distribution `ladybug4j-benchmark`, import package `lb4j_bench`,
CLI `lb4j-bench`. (ladybug4j = operator's columnar Java engine that reads the
Ladybug native DB file and exposes Arrow + Bolt APIs; joins the engine list later.)

## Core principle

**Engines are dumb, the harness is smart.** An engine adapter is ~20–40 lines:
open, run one query, close (+ version). Everything else — timing, warm-up,
repetitions, isolation, memory limits, server lifecycle, validation,
profiling hooks, env capture, reporting — lives in the harness and is shared.

## Repository tree

```
pyproject.toml                 # uv workspace root; one optional extra per engine
.python-version                # 3.13 (pinned for reproducibility; lance-csr needs >=3.12)
uv.lock                        # commit it
LICENSE, LICENSE-APACHE, LICENSE-WTFPL   # Apache-2.0 OR WTFPL
AGENTS.md / CLAUDE.md          # agent rules
docs/                          # RESERVED for humans / future website

native/bolt-arrow/             # pyo3 + neo4rs -> `lb4j-bolt` (import lb4j_bolt)
  src/lib.rs                   # BoltClient: query_arrow / query_drain / execute
  src/convert.rs               # Bolt value -> Arrow builders; Python params -> Bolt
  python/lb4j_bolt/            # thin facade + .pyi

src/lb4j_bench/
  engines/                     # SIMPLE. One file per engine. Read me first.
    base.py                    # Engine, EngineContext, Endpoint
    registry.py                # name -> class (lazy imports; extras optional)
    neo4j_community.py         # server, Bolt via lb4j_bolt
    ladybug.py  duckpgq.py  lance_csr.py  relate.py   # embedded, Arrow-native
  harness/                     # COMPLEX. Engine authors never touch this.
    cli.py plan.py orchestrator.py worker.py timing.py warmup.py servers.py
    isolation.py validate.py profiling.py envinfo.py results.py
  datasets/  queries/  report/ # (empty packages) dataset prep, query catalog, reporting

queries/<group>/               # DATA, not code; dirs mirror result groups
  lsqb snb-interactive snb-bi finbench custom/<9 groups> spill/<4 groups>
  # each query: <id>.toml (group, datasets, params), <id>.cypher / <id>.sql,
  #             optional <id>.<engine>.cypher override
configs/engines/<engine>.toml  # version, memory, threads, JVM flags, warm-up policy
configs/suites/  configs/limits/
tests/native/                  # lb4j_bolt tests (need live Neo4j, marker `neo4j`)
# gitignored: /data /datasets /servers /results/raw /profiles .venv
```

## Engine contract

One contract for all engines: `run(query, params) -> pyarrow.Table`, fully
materialized. Classes carry `name`, `dialect` ("cypher" | "sql-pgq"), and
`kind` ("embedded" | "server"). Server engines get `ctx.endpoint` from the
harness; resource knobs come from `ctx.config` (configs/engines/*.toml).

Ingest is NOT measured (for now); DB building is a separate untimed setup step.

## Why the native Bolt client (decision)

The official Python driver loops per record in Python; Arrow engines don't.
`lb4j_bolt` streams and decodes records in Rust with the GIL released and
returns a pyarrow Table, so the Bolt path is comparable to native Arrow
output. Measured 2026-12-26 (Neo4j 2026.11.0, 1M rows × (int, string)):
lb4j_bolt query_arrow 1.75 s, query_drain 1.44 s; neo4j-python 6.4.1
11.1 s with neo4j-rust-ext, 13.5 s without (+ to-arrow).

Gotchas:
- neo4rs 0.8 stores rows in a HashMap: RETURN column order is lost, so
  columns are ordered by name. validate.py must compare by column name.
- neo4rs builds a HashMap + serde-deserializes per row: that client overhead
  is inside the timed region. If it matters, patch/fork neo4rs to expose raw
  field/value lists (`[patch.crates-io]`).
- Integer widths differ across engines (ladybug returns int8 for small
  params): validate.py normalizes ints to int64.
- Unsupported result types (nodes, rels, paths, lists, maps) raise BoltError:
  benchmark queries must return scalar columns.
- DuckDB: use `con.sql(q, params=...).to_arrow_table()`; the DB-API
  `execute().to_arrow_table()` path makes an extra copy (duckdb 2.0 warns).

## Process model

```
orchestrator (no engine imports)
  └─ [server engines] servers.py starts neo4j inside systemd scope (limits apply to the server JVM)
  └─ systemd-run --scope -p MemoryMax=... python -m lb4j_bench.harness.worker <RunSpec>
        open → warm-up → N measured iterations → close
        writes JSONL to results/raw/<run-id>/
```

- One worker process per (engine, dataset, suite-chunk): crash/OOM of one
  engine never kills the run; it is recorded as `status=oom|timeout|error`.
- Embedded engines: limits apply to the worker. Server engines: limits apply to
  the server; the client is light.
- JVM warm-up is a harness policy (`until-stable` by default for JVM).
- `lb4j-bench one --engine X --query Y --loop 60s --pause` = profiler entry
  point: prints PIDs (worker and server), waits, then loops the query.
  Rust code is built with line-table debug info for perf/flamegraphs.

## Result record (JSONL, one line per iteration)

run_id, engine, engine_version, dataset, scale_factor, group, query_id,
phase (warmup|measure), iteration, wall_ns, rows, status, limits profile,
cache state, git sha. Env snapshot stored once per run.

## Relate (decision 2026-12-26)

Relate (github.com/relatedb/relate) is a standalone embedded, in-memory Rust
engine — NOT a Neo4j add-on. Benchmarked embedded via `relate-db`
(`Database.execute_arrow` -> Arrow IPC bytes, keeps RETURN order; IPC decode
~0.3 ms for 1M rows). No paging => excluded from spill groups. Gotcha: an EMPTY result types
columns loosely (an int column came back as `string`) — validate.py must not
compare types of empty results. Optional later:
`relate-bolt` server variant (`relate serve --bolt`), Bolt 4.4/5.4 only.

## neo4rs versions (measured 2026-12-26, 1M rows, int+string)

- 0.8.1 offers Bolt 4.0/4.1 only -> cannot connect to Relate's Bolt server.
- 0.9.0-rc.12 offers 4.4 and works with Neo4j and Relate, but is ~4–6x slower
  than 0.8.1 on Neo4j (fetch 100k: 5.2 s vs 1.3 s), cause not investigated.
  `Graph::connect` became sync in 0.9 (call inside the tokio runtime).
- fetch_size matters: neo4rs default 200; 100k gives ~2x on large results.
  Neo4j adapter uses `[client] fetch_size` (default 100000).
- Options for relate-bolt: find the 0.9 regression, or patch 0.8.1's
  handshake to offer 4.4 via `[patch.crates-io]`.

## Open questions

- Dataset canonical format: parquet (default) vs. CSV per engine loader.
