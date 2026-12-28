# Run `aws-ng1`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0', 'relate-bolt': '1.7.0', 'ladybug4j': '0.1.0 (2dc6e05, codegen interpreted)', 'ladybug4j-eager': '0.1.0 (2dc6e05, codegen eager)', 'ladybug4j-bolt': '0.1.0 (2dc6e05)'}
- Git: {'sha': 'dd52bfe5cdcaa81144da8b76f56b2e055c5ff377', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/cycles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| c1 | 109.8 | 619.9 | 25.9 | 654.1 | 62.6 | 62.3 | 255.2 | 224.8 | 245.0 |
| c2 | 482.7 | 249.1 | 79.9 | 732.2 | 11.0 | 11.5 | 18.8 | 20.3 | 19.6 |
| c3 | 280.4 | 64.9 | 117.1 | 69.9 | 3.7 | 4.1 | 16.7 | 16.1 | 15.8 |
| c4 | 128.8 | 41.8 | 38.2 | 634.3 | 57.4 | 58.6 | 50.7 | 52.9 | 51.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 1.46× (4) | 3.79× (4) | 0.55× (4) | 10.74× (4) | 10.28× (4) | 4.66× (4) | 4.71× (4) | 4.72× (4) |

## snb-sf0.1 — custom/factorization

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| fz1 | 328.5 | 92.6 | 22.4 | 93.4 | 28.7 | 29.1 | 24.9 | 27.0 | 26.6 |
| fz2 | 290.0 | 69.8 | 131.2 | 51.6 | 5.24s | 5.13s | 166.1 | 83.2 | 82.2 |
| fz3 | 184.5 | 4.6 | 14.4 | 6.2 | 21.9 | 22.2 | 1.8 | 2.0 | 13.6 |
| fz4 | 369.5 | 21.9 | 12.1 | 38.0 | 29.4 | 31.1 | 10.9 | 11.9 | 9.0 |
| fz5 | 151.3 | 83.5 | 13.8 | 17.5 | 11.2 | 11.5 | 17.9 | 17.2 | 17.1 |
| fz6 | 139.3 | 17.1 | 13.6 | 18.1 | 12.0 | 12.3 | 6.0 | 4.9 | 6.5 |
| fz7 | 65.6 | 4.4 | 5.3 | 3.6 | 0.2 | 0.4 | 1.6 | 1.0 | 1.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 8.06× (7) | 10.85× (7) | 9.49× (7) | 8.62× (7) | 7.63× (7) | 18.13× (7) | 21.12× (7) | 16.26× (7) |

## snb-sf0.1 — custom/frontier

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| fr1 | 1.1 | 1.7 | 5.0 | 2.8 | 0.2 | 0.4 | 1.3 | 1.2 | 1.3 |
| fr10 | 2.7 | 2.2 | 5.3 | 3.1 | 0.8 | 1.1 | 1.4 | 1.5 | 1.6 |
| fr100 | 20.2 | 6.4 | 6.3 | 7.0 | 7.4 | 7.5 | 3.1 | 3.0 | 3.1 |
| fr1000 | 114.3 | 44.6 | 14.2 | 43.5 | 67.1 | 108.5 | 9.4 | 8.8 | 49.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 1.60× (4) | 1.30× (4) | 1.27× (4) | 3.12× (4) | 2.16× (4) | 3.40× (4) | 3.52× (4) | 2.16× (4) |

## snb-sf1 — custom/cycles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| c1 | 508.5 | 1.53s | 296.7 | 7.05s | 320.4 | 321.2 | 1.45s | 1.41s | 1.52s |
| c2 | 3.02s | 399.9 | 1.18s | 7.48s | 30.7 | 32.5 | 38.1 | 39.3 | 37.9 |
| c3 | 1.56s | 117.5 | 38.82s | 398.3 | 9.8 | 11.0 | 28.0 | 29.2 | 28.3 |
| c4 | 797.9 | 211.8 | 426.8 | 3.72s | 52.0 | 54.5 | 1.08s | 1.08s | 1.16s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 3.34× (4) | 0.76× (4) | 0.40× (4) | 24.86× (4) | 23.52× (4) | 5.81× (4) | 5.74× (4) | 5.64× (4) |

## snb-sf1 — custom/factorization

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| fz1 | 4.21s | 162.5 | 129.6 | 668.5 | 253.0 | 243.3 | 73.7 | 80.6 | 81.4 |
| fz2 | 4.63s | 628.6 | 1.65s | 667.8 | 70.79s | 71.18s | 1.44s | 592.1 | 583.6 |
| fz3 | 3.94s | 66.9 | 205.1 | 162.2 | 278.6 | 280.6 | 12.2 | 24.4 | 48.1 |
| fz4 | 5.72s | 290.3 | 24.4 | 855.5 | 427.0 | 436.3 | 53.5 | 62.1 | 61.3 |
| fz5 | 4.27s | 616.4 | 214.6 | 288.6 | 209.9 | 204.8 | 68.1 | 55.5 | 57.2 |
| fz6 | 3.50s | 50.0 | 220.5 | 301.8 | 224.7 | 221.6 | 51.6 | 34.2 | 31.4 |
| fz7 | 765.5 | 5.6 | 12.8 | 7.3 | 1.1 | 1.2 | 5.2 | 4.6 | 8.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 28.36× (7) | 25.86× (7) | 14.39× (7) | 12.47× (7) | 12.27× (7) | 63.16× (7) | 69.77× (7) | 58.58× (7) |

## snb-sf1 — custom/frontier

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| fr1 | 1.9 | 1.6 | 5.7 | 3.0 | 0.5 | 0.7 | 2.3 | 2.6 | 1.4 |
| fr10 | 10.2 | 2.4 | 7.3 | 4.3 | 4.3 | 4.5 | 2.9 | 3.2 | 3.0 |
| fr100 | 92.0 | 6.4 | 11.6 | 16.3 | 40.1 | 38.8 | 9.1 | 8.9 | 8.9 |
| fr1000 | 931.3 | 39.1 | 33.4 | 131.6 | 372.0 | 406.1 | 25.8 | 23.9 | 65.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 6.43× (4) | 3.20× (4) | 2.79× (4) | 2.64× (4) | 2.38× (4) | 5.73× (4) | 5.59× (4) | 5.10× (4) |

