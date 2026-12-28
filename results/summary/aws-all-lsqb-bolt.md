# Run `aws-all-lsqb`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (7ec36e8)', 'ladybug4j-bolt': '0.1.0 (7ec36e8)', 'lance-csr': '0.20.0', 'neo4j-community': '2026.11.0', 'relate': '1.7.0', 'relate-bolt': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}
- Merged from runs ['aws-rb-lsqb', 'aws-l4j-lsqb', 'aws-lsqb-try1'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## lsqb-sf0.1 — lsqb

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| q1 | 633.7 | 47.3 | 354.8 |
| q2 | 199.0 | 24.5 | 38.4 |
| q3 | 303.8 | 4.0 | 134.4 |
| q4 | 524.3 | 9.2 | 19.3 |
| q5 | 610.8 | 46.4 | 36.5 |
| q6 | 1.80s | 10.4 | 12.3 |
| q7 | 817.2 | 10.8 | 86.4 |
| q8 | 944.1 | 62.1 | 82.0 |
| q9 | 1.93s | 16.0 | 15.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 37.55× (9) | 13.92× (9) |

## lsqb-sf1 — lsqb

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| q1 | 9.44s | 225.9 | 8.15s |
| q2 | 2.42s | 507.3 | 179.8 |
| q3 | 13.38s | 372.1 | 375.8 |
| q4 | 8.20s | 89.6 | 59.9 |
| q5 | 7.32s | 823.7 | 337.9 |
| q6 | 64.46s | 1.29s | 90.3 |
| q7 | 9.67s | 113.7 | 1.03s |
| q8 | 13.16s | 1.25s | 1.02s |
| q9 | 61.22s | 1.54s | 32.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 27.94× (9) | 40.16× (9) |

