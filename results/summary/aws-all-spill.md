# Run `aws-all-spill`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-spill`, limits `{'name': 'spill', 'MemoryMax': '2G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (7ec36e8)', 'ladybug4j-bolt': '0.1.0 (7ec36e8)', 'lance-csr': '0.20.0', 'neo4j-community': '2026.11.0', 'relate': None}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}
- Merged from runs ['aws-l4j-spill', 'aws-spill-neo4j-try3', 'aws-spill-try1'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — spill/agg

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|
| a1 | 1.61s | 3.38s | 199.2 | 617.6 | n/s | 405.1 | error |
| a2 | 1.51s | 4.47s | 89.9 | oom | n/s | 547.4 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 0.40× (2) | 11.65× (2) | 2.61× (1) | – | 3.31× (2) | – |

## snb-sf0.1 — spill/join

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|
| j1 | 5.72s | 399.7 | 113.8 | oom | n/s | 179.6 | error |
| j2 | 2.35s | 210.7 | 95.2 | oom | n/s | 139.6 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 12.64× (2) | 35.24× (2) | – | – | 23.17× (2) | – |

## snb-sf0.1 — spill/planner

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|
| pl1 | 2.19s | 348.3 | 5.9 | 415.0 | n/s | 124.3 | error |
| pl2 | 238.8 | 78.6 | 6.1 | 69.9 | n/s | 38.8 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 4.37× (2) | 119.54× (2) | 4.24× (2) | – | 10.41× (2) | – |

## snb-sf0.1 — spill/sort

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|
| so1 | 3.69s | 2.67s | 300.3 | 705.3 | n/s | 342.0 | 372.9 |
| so2 | 1.64s | 813.0 | 370.6 | 146.7 | n/s | 289.8 | 296.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 1.67× (2) | 7.37× (2) | 7.64× (2) | – | 7.81× (2) | 7.39× (2) |

## snb-sf1 — spill/agg

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|
| a1 | 64.55s | error | 13.52s | oom | n/s | timeout | error |
| a2 | error | error | 90.92s ? | oom | n/s | timeout | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | – | 4.78× (1) | – | – | – | – |

## snb-sf1 — spill/join

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|
| j1 | timeout | error | 118.24s ? | oom | n/s | error | error |
| j2 | error | error | 134.62s ? | oom | n/s | error | error |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – |

## snb-sf1 — spill/planner

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|
| pl1 | 74.55s | error | 13.2 | 7.84s | n/s | oom | error |
| pl2 | 7.97s | 379.3 | 42.2 | 1.42s | n/s | 7.01s | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 21.01× (1) | 1033.21× (2) | 7.30× (2) | – | 1.14× (1) | – |

## snb-sf1 — spill/sort

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|
| so1 | oom | error | 23.12s ? | oom | n/s | error | error |
| so2 | error | error | 27.52s ? | oom | n/s | oom | error |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | ladybug4j-bolt | spill/agg/a1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'coLikes' has type INT128, which has values outsid |
| snb-sf0.1 | ladybug4j-bolt | spill/agg/a2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'paths' has type INT128, which has values outside  |
| snb-sf0.1 | ladybug4j-bolt | spill/join/j1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'weighted' has type INT128, which has values outsi |
| snb-sf0.1 | ladybug4j-bolt | spill/join/j2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'tags' has type INT128, which has values outside a |
| snb-sf0.1 | ladybug4j-bolt | spill/planner/pl1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'messages' has type INT128, which has values outsi |
| snb-sf0.1 | ladybug4j-bolt | spill/planner/pl2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'isolated' has type INT128, which has values outsi |
| snb-sf1 | ladybug4j | spill/agg/a1 | timeout |  |
| snb-sf1 | ladybug4j | spill/agg/a2 | timeout |  |
| snb-sf1 | ladybug4j | spill/join/j1 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 9 of pipeline 4 failed: java.lang.OutOfMemoryError: Java heap space |
| snb-sf1 | ladybug4j | spill/join/j2 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 1 of pipeline 2 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: page cache of 2 |
| snb-sf1 | ladybug4j | spill/planner/pl1 | oom |  |
| snb-sf1 | ladybug4j | spill/sort/so1 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 13 of pipeline 2 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: memory limit d |
| snb-sf1 | ladybug4j | spill/sort/so2 | oom |  |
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
| snb-sf0.1 | lance-csr | spill/agg/a2 | oom |  |
| snb-sf0.1 | lance-csr | spill/join/j1 | oom |  |
| snb-sf0.1 | lance-csr | spill/join/j2 | oom |  |
| snb-sf1 | ladybug | spill/agg/a1 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/agg/a2 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/join/j1 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/join/j2 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/planner/pl1 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/sort/so1 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/sort/so2 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | lance-csr | spill/agg/a1 | oom |  |
| snb-sf1 | lance-csr | spill/agg/a2 | oom |  |
| snb-sf1 | lance-csr | spill/join/j1 | oom |  |
| snb-sf1 | lance-csr | spill/join/j2 | oom |  |
| snb-sf1 | lance-csr | spill/sort/so1 | oom |  |
| snb-sf1 | lance-csr | spill/sort/so2 | oom |  |
