# Run `aws-l4j3-lsqb`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (86912b8, codegen interpreted)', 'ladybug4j-eager': '0.1.0 (86912b8, codegen eager)', 'ladybug4j-bolt': '0.1.0 (86912b8)'}
- Git: {'sha': '3e038b2500adda1a499e0c48b19bf91ba1deb17e', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## lsqb-sf0.1 — lsqb

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| q1 | 258.0 | 265.7 | 241.4 |
| q2 | 23.1 | 21.0 | 24.0 |
| q3 | 35.9 | 36.8 | 35.9 |
| q4 | 7.5 | 6.9 | 7.6 |
| q5 | 31.4 | 28.4 | 34.8 |
| q6 | 6.9 | 6.0 | 6.6 |
| q7 | 79.5 | 85.3 | 84.7 |
| q8 | 75.4 | 77.4 | 79.4 |
| q9 | 13.0 | 13.0 | 13.2 |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## lsqb-sf1 — lsqb

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| q1 | 8.09s | 7.97s | 8.23s |
| q2 | 150.1 | 152.2 | 153.2 |
| q3 | 312.1 | 320.3 | 315.8 |
| q4 | 47.9 | 46.1 | 51.7 |
| q5 | 335.3 | 348.0 | 345.9 |
| q6 | 88.6 | 57.9 | 56.6 |
| q7 | 992.3 | 1.05s | 1.07s |
| q8 | 991.6 | 1.03s | 1.02s |
| q9 | 26.4 | 26.7 | 26.7 |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

