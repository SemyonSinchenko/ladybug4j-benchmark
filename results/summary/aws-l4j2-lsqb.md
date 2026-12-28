# Run `aws-l4j2-lsqb`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (2dc6e05, codegen interpreted)', 'ladybug4j-eager': '0.1.0 (2dc6e05, codegen eager)', 'ladybug4j-bolt': '0.1.0 (2dc6e05)'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## lsqb-sf0.1 — lsqb

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| q1 | 269.0 | 263.0 | 258.3 |
| q2 | 20.0 | 23.5 | 21.4 |
| q3 | 35.8 | 36.4 | 35.5 |
| q4 | 8.2 | 6.6 | 7.8 |
| q5 | 29.6 | 31.6 | 31.1 |
| q6 | 7.4 | 6.2 | 6.0 |
| q7 | 73.6 | 78.4 | 88.6 |
| q8 | 74.6 | 80.0 | 80.9 |
| q9 | 12.8 | 13.1 | 12.9 |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## lsqb-sf1 — lsqb

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| q1 | 7.89s | 8.18s | 7.92s |
| q2 | 152.2 | 151.8 | 157.5 |
| q3 | 315.2 | 318.9 | 321.6 |
| q4 | 48.6 | 47.7 | 48.3 |
| q5 | 338.3 | 350.3 | 350.6 |
| q6 | 90.2 | 55.5 | 54.5 |
| q7 | 1.03s | 1.07s | 1.07s |
| q8 | 1.03s | 1.07s | 1.05s |
| q9 | 27.0 | 27.2 | 27.0 |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

