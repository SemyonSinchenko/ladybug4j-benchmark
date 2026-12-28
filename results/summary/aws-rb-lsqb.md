# Run `aws-rb-lsqb`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'relate-bolt': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## lsqb-sf0.1 — lsqb

| query | relate-bolt |
|---|---:|
| q1 | 47.3 |
| q2 | 24.5 |
| q3 | 4.0 |
| q4 | 9.2 |
| q5 | 46.4 |
| q6 | 10.4 |
| q7 | 10.8 |
| q8 | 62.1 |
| q9 | 16.0 |
| **speedup vs neo4j-community** (geomean, n) | – |

## lsqb-sf1 — lsqb

| query | relate-bolt |
|---|---:|
| q1 | 225.9 |
| q2 | 507.3 |
| q3 | 372.1 |
| q4 | 89.6 |
| q5 | 823.7 |
| q6 | 1.29s |
| q7 | 113.7 |
| q8 | 1.25s |
| q9 | 1.54s |
| **speedup vs neo4j-community** (geomean, n) | – |

