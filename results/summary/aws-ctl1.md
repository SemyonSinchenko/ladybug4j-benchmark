# Run `aws-ctl1`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.21.0', 'relate': '1.7.0', 'relate-bolt': '1.7.0', 'ladybug4j': '0.1.0 (86912b8, codegen interpreted)', 'ladybug4j-eager': '0.1.0 (86912b8, codegen eager)', 'ladybug4j-bolt': '0.1.0 (86912b8)'}
- Git: {'sha': 'a087893c5bca1c3c03ca1dd430b337d677975299', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/open

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| op1 | n/s | 97.7 | 47.1 | 44.2 | 1.99s | n/s | 691.5 | 684.0 | n/s |
| op2 | n/s | 100.9 | 48.2 | 44.6 | 2.00s | n/s | 760.6 | 761.1 | n/s |
| op3 | n/s | 107.4 | 49.2 | 43.5 | 2.00s | n/s | 815.5 | 832.7 | n/s |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – | – | – |

## snb-sf0.1 — custom/scan

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| sc1 | 24.5 | 2.1 | 1.0 | 0.9 | 5.6 | 7.5 | 4.4 | 2.4 | 3.7 |
| sc2 | 117.4 | 23.7 | 15.2 | 2.5 | 27.1 | 27.2 | 12.6 | 13.6 | 14.4 |
| sc3 | 143.4 | 35.4 | 18.6 | 7.5 | 28.4 | 29.5 | 16.7 | 98.5 | 33.5 |
| sc4 | 117.7 | 14.7 | 10.6 | 3.0 | 21.3 | 23.4 | 11.0 | 12.6 | 10.6 |
| sc5 | 21.9 | 5.0 | 3.6 | 3.6 | 5.5 | 5.8 | 3.8 | 4.2 | 3.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 6.05× (5) | 10.09× (5) | 22.47× (5) | 4.62× (5) | 4.21× (5) | 7.74× (5) | 5.73× (5) | 6.81× (5) |

## snb-sf1 — custom/open

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| op1 | n/s | 103.3 | 48.9 | 218.3 | 28.21s | n/s | 708.0 | 711.1 | n/s |
| op2 | n/s | 105.5 | 48.2 | 193.7 | 28.22s | n/s | 775.7 | 782.6 | n/s |
| op3 | n/s | 113.0 | 50.7 | 199.4 | 28.20s | n/s | 870.0 | 876.0 | n/s |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – | – | – |

## snb-sf1 — custom/scan

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| sc1 | 219.8 | 2.9 | 1.0 | 3.8 | 46.4 | 57.0 | 6.9 | 6.4 | 6.7 |
| sc2 | 1.12s | 218.3 | 37.2 | 14.8 | 198.5 | 204.2 | 69.1 | 66.6 | 66.4 |
| sc3 | 1.45s | 269.5 | 40.6 | 39.9 | 213.5 | 215.1 | 88.9 | 88.8 | 89.1 |
| sc4 | 1.22s | 123.7 | 21.6 | 12.6 | 162.0 | 174.6 | 39.1 | 32.9 | 46.6 |
| sc5 | 237.8 | 10.3 | 9.5 | 10.2 | 20.6 | 20.9 | 23.9 | 24.8 | 18.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 13.64× (5) | 50.29× (5) | 51.54× (5) | 6.91× (5) | 6.47× (5) | 19.19× (5) | 20.21× (5) | 19.73× (5) |

