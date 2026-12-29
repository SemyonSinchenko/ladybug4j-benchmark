# Run `aws-lc21-spill`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-spill`, limits `{'name': 'spill', 'MemoryMax': '2G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'lance-csr': '0.21.0'}
- Git: {'sha': 'b56a06f755b86bb7c29af75de5b9e6054a0df2ff', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — spill/agg

| query | lance-csr |
|---|---:|
| a1 | oom |
| a2 | 786.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — spill/join

| query | lance-csr |
|---|---:|
| j1 | oom |
| j2 | oom |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — spill/planner

| query | lance-csr |
|---|---:|
| pl1 | 419.9 ? |
| pl2 | 71.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — spill/sort

| query | lance-csr |
|---|---:|
| so1 | 720.0 ? |
| so2 | 146.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — spill/agg

| query | lance-csr |
|---|---:|
| a1 | oom |
| a2 | oom |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — spill/join

| query | lance-csr |
|---|---:|
| j1 | oom |
| j2 | oom |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — spill/planner

| query | lance-csr |
|---|---:|
| pl1 | 7.93s ? |
| pl2 | 1.44s ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — spill/sort

| query | lance-csr |
|---|---:|
| so1 | oom |
| so2 | oom |
| **speedup vs neo4j-community** (geomean, n) | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | lance-csr | spill/agg/a1 | oom |  |
| snb-sf0.1 | lance-csr | spill/join/j1 | oom |  |
| snb-sf0.1 | lance-csr | spill/join/j2 | oom |  |
| snb-sf1 | lance-csr | spill/agg/a1 | oom |  |
| snb-sf1 | lance-csr | spill/agg/a2 | oom |  |
| snb-sf1 | lance-csr | spill/join/j1 | oom |  |
| snb-sf1 | lance-csr | spill/join/j2 | oom |  |
| snb-sf1 | lance-csr | spill/sort/so1 | oom |  |
| snb-sf1 | lance-csr | spill/sort/so2 | oom |  |
