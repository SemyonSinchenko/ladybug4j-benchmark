# Run `aws-spill-neo4j-try2`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-spill`, limits `{'name': 'spill', 'MemoryMax': '2G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — spill/agg

| query | neo4j-community |
|---|---:|
| a1 | 1.45s |
| a2 | 1.51s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) |

## snb-sf0.1 — spill/join

| query | neo4j-community |
|---|---:|
| j1 | 5.86s |
| j2 | 2.35s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) |

## snb-sf0.1 — spill/planner

| query | neo4j-community |
|---|---:|
| pl1 | 2.17s |
| pl2 | 241.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) |

## snb-sf0.1 — spill/sort

| query | neo4j-community |
|---|---:|
| so1 | 3.71s |
| so2 | 1.64s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) |

## snb-sf1 — spill/agg

| query | neo4j-community |
|---|---:|
| a1 | 64.99s |
| a2 | timeout |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) |

## snb-sf1 — spill/join

| query | neo4j-community |
|---|---:|
| j1 | error |
| j2 | error |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — spill/planner

| query | neo4j-community |
|---|---:|
| pl1 | error |
| pl2 | error |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — spill/sort

| query | neo4j-community |
|---|---:|
| so1 | error |
| so2 | error |
| **speedup vs neo4j-community** (geomean, n) | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf1 | neo4j-community | spill/agg/a2 | timeout |  |
| snb-sf1 | neo4j-community | spill/join/j1 | error | start:  |
| snb-sf1 | neo4j-community | spill/join/j2 | error | start:  |
| snb-sf1 | neo4j-community | spill/planner/pl1 | error | start:  |
| snb-sf1 | neo4j-community | spill/planner/pl2 | error | start:  |
| snb-sf1 | neo4j-community | spill/sort/so1 | error | start:  |
| snb-sf1 | neo4j-community | spill/sort/so2 | error | start:  |
