# Run `aws-lc21-lsqb`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'lance-csr': '0.21.0'}
- Git: {'sha': 'b56a06f755b86bb7c29af75de5b9e6054a0df2ff', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## lsqb-sf0.1 — lsqb

| query | lance-csr |
|---|---:|
| q1 | 146.8 |
| q2 | 8.2 |
| q3 | 370.6 |
| q4 | 5.3 |
| q5 | 21.3 |
| q6 | 136.0 |
| q7 | 19.6 |
| q8 | 30.9 |
| q9 | 1.15s |
| **speedup vs neo4j-community** (geomean, n) | – |

## lsqb-sf1 — lsqb

| query | lance-csr |
|---|---:|
| q1 | 4.03s |
| q2 | 89.3 |
| q3 | 16.39s |
| q4 | 101.4 |
| q5 | 631.1 |
| q6 | 4.45s |
| q7 | 473.9 |
| q8 | 759.1 |
| q9 | 58.19s |
| **speedup vs neo4j-community** (geomean, n) | – |

