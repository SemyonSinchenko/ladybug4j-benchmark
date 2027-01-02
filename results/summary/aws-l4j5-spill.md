# Run `aws-l4j5-spill`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-spill`, limits `{'name': 'spill', 'MemoryMax': '2G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (53a9826, codegen adaptive)', 'ladybug4j-bolt': '0.1.0 (53a9826)'}
- Git: {'sha': '5d57f6eed42e1e8592c70f7461acc979a9eedecc', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — spill/agg

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| a1 | 430.6 ? | 427.2 ? |
| a2 | 509.2 ? | 524.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — spill/join

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| j1 | 152.6 ? | 174.0 ? |
| j2 | 127.1 ? | 133.0 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — spill/planner

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| pl1 | 28.7 ? | 29.6 ? |
| pl2 | 21.7 ? | 25.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — spill/sort

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| so1 | 746.4 ? | 775.8 ? |
| so2 | 559.7 ? | 593.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — spill/agg

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| a1 | timeout | timeout |
| a2 | timeout | timeout |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — spill/join

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| j1 | error | error |
| j2 | error | oom |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — spill/planner

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| pl1 | 130.5 ? | 64.7 ? |
| pl2 | 80.6 ? | 80.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — spill/sort

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| so1 | oom | oom |
| so2 | oom | oom |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf1 | ladybug4j | spill/agg/a1 | timeout |  |
| snb-sf1 | ladybug4j | spill/agg/a2 | timeout |  |
| snb-sf1 | ladybug4j | spill/join/j1 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 9 of pipeline 3 failed: java.lang.OutOfMemoryError: Java heap space |
| snb-sf1 | ladybug4j | spill/join/j2 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 2 of pipeline 1 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: page cache of 2 |
| snb-sf1 | ladybug4j | spill/sort/so1 | oom |  |
| snb-sf1 | ladybug4j | spill/sort/so2 | oom |  |
| snb-sf1 | ladybug4j-bolt | spill/agg/a1 | timeout |  |
| snb-sf1 | ladybug4j-bolt | spill/agg/a2 | timeout |  |
| snb-sf1 | ladybug4j-bolt | spill/join/j1 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.DatabaseError.Statement.ExecutionFailed" }), Bol |
| snb-sf1 | ladybug4j-bolt | spill/join/j2 | oom | BoltError: an IO error occurred: unexpected end of file |
| snb-sf1 | ladybug4j-bolt | spill/sort/so1 | oom | BoltError: an IO error occurred: unexpected end of file |
| snb-sf1 | ladybug4j-bolt | spill/sort/so2 | oom | BoltError: an IO error occurred: unexpected end of file |
