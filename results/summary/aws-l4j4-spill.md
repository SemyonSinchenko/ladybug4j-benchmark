# Run `aws-l4j4-spill`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-spill`, limits `{'name': 'spill', 'MemoryMax': '2G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (92c580d, codegen adaptive)', 'ladybug4j-bolt': '0.1.0 (92c580d)'}
- Git: {'sha': '5d57f6eed42e1e8592c70f7461acc979a9eedecc', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — spill/agg

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| a1 | 444.6 ? | 420.6 ? |
| a2 | 548.8 ? | 528.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — spill/join

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| j1 | 149.2 ? | 157.0 ? |
| j2 | 128.9 ? | 133.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — spill/planner

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| pl1 | 26.1 ? | 29.7 ? |
| pl2 | 23.7 ? | 26.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — spill/sort

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| so1 | 335.4 ? | 349.4 ? |
| so2 | 304.0 ? | 298.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — spill/agg

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| a1 | timeout | oom |
| a2 | timeout | timeout |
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
| pl1 | 171.7 ? | 134.4 ? |
| pl2 | 76.4 ? | 85.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — spill/sort

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| so1 | error | oom |
| so2 | oom | error |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf1 | ladybug4j | spill/agg/a1 | timeout |  |
| snb-sf1 | ladybug4j | spill/agg/a2 | timeout |  |
| snb-sf1 | ladybug4j | spill/join/j1 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 9 of pipeline 3 failed: java.lang.OutOfMemoryError: Java heap space |
| snb-sf1 | ladybug4j | spill/join/j2 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 2 of pipeline 1 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: page cache of 3 |
| snb-sf1 | ladybug4j | spill/sort/so1 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 13 of pipeline 2 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: memory limit d |
| snb-sf1 | ladybug4j | spill/sort/so2 | oom |  |
| snb-sf1 | ladybug4j-bolt | spill/agg/a1 | oom | BoltError: an IO error occurred: unexpected end of file |
| snb-sf1 | ladybug4j-bolt | spill/agg/a2 | timeout |  |
| snb-sf1 | ladybug4j-bolt | spill/join/j1 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "LBJ-processor-memory-limit: operator 3 of pipelin |
| snb-sf1 | ladybug4j-bolt | spill/join/j2 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.TransactionMemoryLimit" } |
| snb-sf1 | ladybug4j-bolt | spill/sort/so1 | oom | BoltError: an IO error occurred: unexpected end of file |
| snb-sf1 | ladybug4j-bolt | spill/sort/so2 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.TransactionMemoryLimit" } |
