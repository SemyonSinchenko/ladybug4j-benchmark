# Run `aws-l4j-lsqb`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug4j': '0.1.0 (7ec36e8)', 'ladybug4j-bolt': '0.1.0 (7ec36e8)'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## lsqb-sf0.1 — lsqb

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| q1 | 633.7 | 292.6 | 354.8 |
| q2 | 199.0 | 31.1 | 38.4 |
| q3 | 303.8 | 94.3 | 134.4 |
| q4 | 524.3 | 20.7 | 19.3 |
| q5 | 610.8 | 40.4 | 36.5 |
| q6 | 1.80s | 11.8 | 12.3 |
| q7 | 817.2 | 84.0 | 86.4 |
| q8 | 944.1 | 88.2 | 82.0 |
| q9 | 1.93s | 18.4 | 15.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 14.51× (9) | 13.92× (9) |

## lsqb-sf1 — lsqb

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| q1 | 9.44s | 8.20s | 8.15s |
| q2 | 2.42s | 159.5 | 179.8 |
| q3 | 13.38s | 366.6 | 375.8 |
| q4 | 8.20s | 61.5 | 59.9 |
| q5 | 7.32s | 343.3 | 337.9 |
| q6 | 64.46s | 90.9 | 90.3 |
| q7 | 9.67s | 997.3 | 1.03s |
| q8 | 13.16s | 1.04s | 1.02s |
| q9 | 61.22s | 31.0 | 32.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 40.79× (9) | 40.16× (9) |

