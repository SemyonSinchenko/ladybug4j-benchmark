# Run `aws-ng-lsqb`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neug': '0.4.1'}
- Git: {'sha': '052c93f176420b2613ce62916f1d5edb156a075e', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## lsqb-sf0.1 — lsqb

| query | neug |
|---|---:|
| q1 | 244.9 |
| q2 | 46.6 |
| q3 | 64.2 |
| q4 | 25.1 |
| q5 | 123.2 |
| q6 | 244.2 |
| q7 | 64.7 |
| q8 | 90.9 |
| q9 | 259.4 |
| **speedup vs neo4j-community** (geomean, n) | – |

## lsqb-sf1 — lsqb

| query | neug |
|---|---:|
| q1 | 6.74s |
| q2 | 1.20s |
| q3 | 1.40s |
| q4 | 247.2 |
| q5 | 1.62s |
| q6 | 7.69s |
| q7 | 948.4 |
| q8 | 1.38s |
| q9 | 9.44s |
| **speedup vs neo4j-community** (geomean, n) | – |

