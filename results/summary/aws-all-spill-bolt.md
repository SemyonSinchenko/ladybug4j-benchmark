# Run `aws-all-spill`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-spill`, limits `{'name': 'spill', 'MemoryMax': '2G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (7ec36e8)', 'ladybug4j-bolt': '0.1.0 (7ec36e8)', 'lance-csr': '0.20.0', 'neo4j-community': '2026.11.0', 'relate': None}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}
- Merged from runs ['aws-l4j-spill', 'aws-spill-neo4j-try3', 'aws-spill-try1'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — spill/agg

| query | neo4j-community | ladybug4j-bolt |
|---|---:|---:|
| a1 | 1.61s | error |
| a2 | 1.51s | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | – |

## snb-sf0.1 — spill/join

| query | neo4j-community | ladybug4j-bolt |
|---|---:|---:|
| j1 | 5.72s | error |
| j2 | 2.35s | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | – |

## snb-sf0.1 — spill/planner

| query | neo4j-community | ladybug4j-bolt |
|---|---:|---:|
| pl1 | 2.19s | error |
| pl2 | 238.8 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | – |

## snb-sf0.1 — spill/sort

| query | neo4j-community | ladybug4j-bolt |
|---|---:|---:|
| so1 | 3.69s | 372.9 |
| so2 | 1.64s | 296.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 7.39× (2) |

## snb-sf1 — spill/agg

| query | neo4j-community | ladybug4j-bolt |
|---|---:|---:|
| a1 | 64.55s | error |
| a2 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | – |

## snb-sf1 — spill/join

| query | neo4j-community | ladybug4j-bolt |
|---|---:|---:|
| j1 | timeout | error |
| j2 | error | error |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — spill/planner

| query | neo4j-community | ladybug4j-bolt |
|---|---:|---:|
| pl1 | 74.55s | error |
| pl2 | 7.97s | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | – |

## snb-sf1 — spill/sort

| query | neo4j-community | ladybug4j-bolt |
|---|---:|---:|
| so1 | oom | error |
| so2 | error | error |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | ladybug4j-bolt | spill/agg/a1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'coLikes' has type INT128, which has values outsid |
| snb-sf0.1 | ladybug4j-bolt | spill/agg/a2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'paths' has type INT128, which has values outside  |
| snb-sf0.1 | ladybug4j-bolt | spill/join/j1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'weighted' has type INT128, which has values outsi |
| snb-sf0.1 | ladybug4j-bolt | spill/join/j2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'tags' has type INT128, which has values outside a |
| snb-sf0.1 | ladybug4j-bolt | spill/planner/pl1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'messages' has type INT128, which has values outsi |
| snb-sf0.1 | ladybug4j-bolt | spill/planner/pl2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'isolated' has type INT128, which has values outsi |
| snb-sf1 | ladybug4j-bolt | spill/agg/a1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'coLikes' has type INT128, which has values outsid |
| snb-sf1 | ladybug4j-bolt | spill/agg/a2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'paths' has type INT128, which has values outside  |
| snb-sf1 | ladybug4j-bolt | spill/join/j1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'weighted' has type INT128, which has values outsi |
| snb-sf1 | ladybug4j-bolt | spill/join/j2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'tags' has type INT128, which has values outside a |
| snb-sf1 | ladybug4j-bolt | spill/planner/pl1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'messages' has type INT128, which has values outsi |
| snb-sf1 | ladybug4j-bolt | spill/planner/pl2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'isolated' has type INT128, which has values outsi |
| snb-sf1 | ladybug4j-bolt | spill/sort/so1 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.TransactionMemoryLimit" } |
| snb-sf1 | ladybug4j-bolt | spill/sort/so2 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.TransactionMemoryLimit" } |
| snb-sf1 | neo4j-community | spill/agg/a2 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.MemoryPoolOutOfMemoryErro |
| snb-sf1 | neo4j-community | spill/join/j1 | timeout |  |
| snb-sf1 | neo4j-community | spill/join/j2 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "The allocation of an extra 2.0 MiB would use more |
| snb-sf1 | neo4j-community | spill/sort/so1 | oom | BoltError: unexpected response for PULL: Err(IOError { detail: Kind(UnexpectedEof) }) |
| snb-sf1 | neo4j-community | spill/sort/so2 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.MemoryPoolOutOfMemoryErro |
