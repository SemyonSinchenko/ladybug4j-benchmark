# Run `aws-l4j2-spill`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-spill`, limits `{'name': 'spill', 'MemoryMax': '2G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (2dc6e05, codegen interpreted)', 'ladybug4j-eager': '0.1.0 (2dc6e05, codegen eager)', 'ladybug4j-bolt': '0.1.0 (2dc6e05)'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — spill/agg

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| a1 | 400.7 ? | 498.8 ? | 512.2 ? |
| a2 | 497.7 ? | 518.4 ? | 507.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — spill/join

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| j1 | 145.2 ? | 156.0 ? | 153.3 ? |
| j2 | 142.6 ? | 128.6 ? | 116.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — spill/planner

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| pl1 | 104.5 ? | 107.2 ? | 108.0 ? |
| pl2 | 28.1 ? | 32.3 ? | 36.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — spill/sort

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| so1 | 342.3 ? | 334.3 ? | 339.0 ? |
| so2 | 289.6 ? | 321.2 ? | 312.6 ? |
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
| pl2 | 7.74s ? | 8.25s ? | oom |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — spill/sort

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| so1 | error | oom | error |
| so2 | oom | error | error |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf1 | ladybug4j | spill/agg/a1 | timeout |  |
| snb-sf1 | ladybug4j | spill/agg/a2 | timeout |  |
| snb-sf1 | ladybug4j | spill/join/j1 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 9 of pipeline 3 failed: java.lang.OutOfMemoryError: Java heap space |
| snb-sf1 | ladybug4j | spill/join/j2 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 2 of pipeline 1 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: page cache of 1 |
| snb-sf1 | ladybug4j | spill/planner/pl1 | oom |  |
| snb-sf1 | ladybug4j | spill/sort/so1 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 13 of pipeline 2 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: memory limit d |
| snb-sf1 | ladybug4j | spill/sort/so2 | oom |  |
| snb-sf1 | ladybug4j-eager | spill/agg/a1 | timeout |  |
| snb-sf1 | ladybug4j-eager | spill/agg/a2 | timeout |  |
| snb-sf1 | ladybug4j-eager | spill/join/j1 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 9 of pipeline 3 failed: java.lang.OutOfMemoryError: Java heap space |
| snb-sf1 | ladybug4j-eager | spill/join/j2 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 2 of pipeline 1 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: page cache of 1 |
| snb-sf1 | ladybug4j-eager | spill/planner/pl1 | oom |  |
| snb-sf1 | ladybug4j-eager | spill/sort/so1 | oom |  |
| snb-sf1 | ladybug4j-eager | spill/sort/so2 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 14 of pipeline 2 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: memory limit d |
| snb-sf1 | ladybug4j-bolt | spill/agg/a1 | timeout |  |
| snb-sf1 | ladybug4j-bolt | spill/agg/a2 | timeout |  |
| snb-sf1 | ladybug4j-bolt | spill/join/j1 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "LBJ-processor-execution-failed: operator 9 of pip |
| snb-sf1 | ladybug4j-bolt | spill/join/j2 | oom | BoltError: an IO error occurred: unexpected end of file |
| snb-sf1 | ladybug4j-bolt | spill/planner/pl1 | oom | BoltError: an IO error occurred: unexpected end of file |
| snb-sf1 | ladybug4j-bolt | spill/planner/pl2 | oom | BoltError: an IO error occurred: unexpected end of file |
| snb-sf1 | ladybug4j-bolt | spill/sort/so1 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "LBJ-processor-memory-limit: operator 13 of pipeli |
| snb-sf1 | ladybug4j-bolt | spill/sort/so2 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.TransactionMemoryLimit" } |
