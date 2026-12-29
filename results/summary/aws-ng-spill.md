# Run `aws-ng-spill`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-spill`, limits `{'name': 'spill', 'MemoryMax': '2G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {}
- Git: {'sha': '052c93f176420b2613ce62916f1d5edb156a075e', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — spill/agg

| query | neug |
|---|---:|
| a1 | n/s |
| a2 | n/s |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — spill/join

| query | neug |
|---|---:|
| j1 | n/s |
| j2 | n/s |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — spill/planner

| query | neug |
|---|---:|
| pl1 | n/s |
| pl2 | n/s |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — spill/sort

| query | neug |
|---|---:|
| so1 | n/s |
| so2 | n/s |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — spill/agg

| query | neug |
|---|---:|
| a1 | n/s |
| a2 | n/s |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — spill/join

| query | neug |
|---|---:|
| j1 | n/s |
| j2 | n/s |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — spill/planner

| query | neug |
|---|---:|
| pl1 | n/s |
| pl2 | n/s |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — spill/sort

| query | neug |
|---|---:|
| so1 | n/s |
| so2 | n/s |
| **speedup vs neo4j-community** (geomean, n) | – |

