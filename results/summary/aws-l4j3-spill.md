# Run `aws-l4j3-spill`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-spill`, limits `{'name': 'spill', 'MemoryMax': '2G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (86912b8, codegen interpreted)', 'ladybug4j-eager': '0.1.0 (86912b8, codegen eager)', 'ladybug4j-bolt': '0.1.0 (86912b8)'}
- Git: {'sha': '3e038b2500adda1a499e0c48b19bf91ba1deb17e', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — spill/agg

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| a1 | 402.5 ? | 487.8 ? | 493.1 ? |
| a2 | 523.1 ? | 509.1 ? | 510.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — spill/join

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| j1 | 150.1 ? | 135.4 ? | 178.3 ? |
| j2 | 135.7 ? | 130.8 ? | 137.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — spill/planner

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| pl1 | 98.9 ? | 98.3 ? | 121.9 ? |
| pl2 | 30.5 ? | 36.2 ? | 39.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — spill/sort

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| so1 | 343.3 ? | 326.2 ? | 329.5 ? |
| so2 | 294.2 ? | 295.5 ? | 285.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — spill/agg

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| a1 | timeout | timeout | timeout |
| a2 | timeout | timeout | timeout |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — spill/join

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| j1 | error | error | error |
| j2 | error | error | oom |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — spill/planner

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| pl1 | oom | oom | oom |
| pl2 | oom | oom | oom |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — spill/sort

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| so1 | error | error | error |
| so2 | error | error | error |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf1 | ladybug4j | spill/agg/a1 | timeout |  |
| snb-sf1 | ladybug4j | spill/agg/a2 | timeout |  |
| snb-sf1 | ladybug4j | spill/join/j1 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 9 of pipeline 3 failed: java.lang.OutOfMemoryError: Java heap space |
| snb-sf1 | ladybug4j | spill/join/j2 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 2 of pipeline 1 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: page cache of 3 |
| snb-sf1 | ladybug4j | spill/planner/pl1 | oom |  |
| snb-sf1 | ladybug4j | spill/planner/pl2 | oom |  |
| snb-sf1 | ladybug4j | spill/sort/so1 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 13 of pipeline 2 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: memory limit d |
| snb-sf1 | ladybug4j | spill/sort/so2 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 14 of pipeline 2 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: memory limit d |
| snb-sf1 | ladybug4j-eager | spill/agg/a1 | timeout |  |
| snb-sf1 | ladybug4j-eager | spill/agg/a2 | timeout |  |
| snb-sf1 | ladybug4j-eager | spill/join/j1 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 9 of pipeline 3 failed: java.lang.OutOfMemoryError: Java heap space |
| snb-sf1 | ladybug4j-eager | spill/join/j2 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 2 of pipeline 1 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: page cache of 4 |
| snb-sf1 | ladybug4j-eager | spill/planner/pl1 | oom |  |
| snb-sf1 | ladybug4j-eager | spill/planner/pl2 | oom |  |
| snb-sf1 | ladybug4j-eager | spill/sort/so1 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 13 of pipeline 2 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: memory limit d |
| snb-sf1 | ladybug4j-eager | spill/sort/so2 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 14 of pipeline 2 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: memory limit d |
| snb-sf1 | ladybug4j-bolt | spill/agg/a1 | timeout |  |
| snb-sf1 | ladybug4j-bolt | spill/agg/a2 | timeout |  |
| snb-sf1 | ladybug4j-bolt | spill/join/j1 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.TransactionMemoryLimit" } |
| snb-sf1 | ladybug4j-bolt | spill/join/j2 | oom | BoltError: an IO error occurred: unexpected end of file |
| snb-sf1 | ladybug4j-bolt | spill/planner/pl1 | oom | BoltError: an IO error occurred: unexpected end of file |
| snb-sf1 | ladybug4j-bolt | spill/planner/pl2 | oom | BoltError: an IO error occurred: unexpected end of file |
| snb-sf1 | ladybug4j-bolt | spill/sort/so1 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.TransactionMemoryLimit" } |
| snb-sf1 | ladybug4j-bolt | spill/sort/so2 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "LBJ-processor-memory-limit: operator 14 of pipeli |
