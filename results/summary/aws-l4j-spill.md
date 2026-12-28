# Run `aws-l4j-spill`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-spill`, limits `{'name': 'spill', 'MemoryMax': '2G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (7ec36e8)', 'ladybug4j-bolt': '0.1.0 (7ec36e8)'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — spill/agg

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| a1 | 405.1 ? | error |
| a2 | 547.4 ? | error |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — spill/join

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| j1 | 179.6 ? | error |
| j2 | 139.6 ? | error |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — spill/planner

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| pl1 | 124.3 ? | error |
| pl2 | 38.8 ? | error |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — spill/sort

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| so1 | 342.0 ? | 372.9 ? |
| so2 | 289.8 ? | 296.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — spill/agg

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| a1 | timeout | error |
| a2 | timeout | error |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — spill/join

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| j1 | error | error |
| j2 | error | error |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — spill/planner

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| pl1 | oom | error |
| pl2 | 7.01s ? | error |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — spill/sort

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| so1 | error | error |
| so2 | oom | error |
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
