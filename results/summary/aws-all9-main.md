# Run `aws-all9-main`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (92c580d, codegen adaptive)', 'ladybug4j-bolt': '0.1.0 (92c580d)', 'lance-csr': '0.21.0', 'neo4j-community': '2026.11.0', 'neug': '0.4.1', 'relate': '1.7.0', 'relate-bolt': '1.7.0'}
- Git: {'sha': '5d57f6eed42e1e8592c70f7461acc979a9eedecc', 'dirty': True}
- Merged from runs ['aws-l4j4-ts2', 'aws-l4j4-main', 'aws-all8-main'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| b1 | 46.9 | 8.8 | 5.2 | 4.6 | 93.5 | 93.5 | 23.6 | 21.5 | 16.4 |
| b2 | 215.2 | 117.5 | 35.0 | 18.7 | 493.1 | 492.5 | 56.5 | 55.8 | error |
| b3 | 102.7 | 18.9 | 6.8 | 7.1 | 227.4 | 227.1 | 12.1 | 10.5 | 54.9 |
| b4 | 183.8 | 12.9 | 26.9 | 9.1 | 563.9 | 566.0 | 55.2 | 44.0 | ~~85.0~~ ✗ |
| b5 | 16.4 | 16.8 | 9.4 | 10.3 | 121.9 | 137.6 | 11.5 | 7.4 | 125.8 |
| b6 | 45.3 | 1.9 | 5.1 | 16.4 | 12.1 | 13.5 | 2.6 | 2.5 | 1.2 |
| b7 | 210.9 | 22.4 | 18.5 | 13.6 | 962.7 | 948.1 | 14.4 | 13.2 | 222.2 |
| b8 | 529.5 | 25.1 | 29.2 | 10.4 | 1.51s | 1.50s | 17.6 | 31.8 | 292.7 |
| b9 | 364.5 | 28.3 | 27.0 | 13.7 | 511.3 | 523.6 | 21.3 | 16.5 | 453.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 7.07× (9) | 8.56× (9) | 11.39× (9) | 0.46× (9) | 0.45× (9) | 7.00× (9) | 7.57× (9) | 1.68× (7) |

## snb-sf0.1 — custom/cycles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| c1 | 109.8 | 619.9 | 25.9 | 659.3 | 62.6 | 62.3 | 957.6 | 968.4 | 214.8 |
| c2 | 482.7 | 249.1 | 79.9 | 720.4 | 11.0 | 11.5 | 146.6 | 142.8 | 33.3 |
| c3 | 280.4 | 64.9 | 117.1 | 69.0 | 3.7 | 4.1 | 189.8 | 181.7 | 28.6 |
| c4 | 128.8 | 41.8 | 38.2 | 622.5 | 57.4 | 58.6 | 105.7 | 105.5 | 211.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 1.46× (4) | 3.79× (4) | 0.55× (4) | 10.74× (4) | 10.28× (4) | 0.91× (4) | 0.92× (4) | 2.58× (4) |

## snb-sf0.1 — custom/datetime

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| ts1 | 122.4 | 22.2 | 14.2 | 4.6 | 283.0 | 271.8 | 16.2 | 13.2 | error |
| ts2 | 126.3 | 20.6 | 13.2 | 9.1 | 303.1 | 290.3 | 38.0 | 17.9 | error |
| ts3 | 177.9 | 20.4 | 24.2 | n/i | 446.3 | 432.8 | 11.0 | 11.1 | error |
| ts4 | 152.8 | 16.0 | 12.5 | 6.2 | 423.9 | 411.7 | 6.3 | 6.9 | error |
| ts5 | 171.7 | 15.7 | 18.6 | 14.5 | 545.0 | 539.4 | 5.2 | 6.1 | 67.7 |
| ts6 | 176.0 | 17.1 | 14.0 | n/i | error | error | 8.6 | error | error |
| ts7 | 132.1 | 14.8 | 11.3 | 3.1 | 448.4 | 437.4 | 6.0 | 5.9 | 59.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 8.35× (7) | 10.00× (7) | 21.57× (5) | 0.37× (6) | 0.38× (6) | 14.67× (7) | 15.64× (6) | 2.37× (2) |

## snb-sf0.1 — custom/degrees

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| d1 | 7.0 | 6.5 | 3.6 | 10.9 | 33.2 | 32.7 | 5.9 | 6.6 | 1.0 |
| d2 | 52.9 | 10.9 | 9.1 | 5.5 | 18.0 | 24.5 | 7.7 | 7.2 | 6.0 |
| d3 | 177.7 | 68.5 | 12.2 | 25.0 | 2.31s | 2.29s | 91.0 | 82.9 | error |
| d4 | 166.4 | 331.5 | 36.2 | 220.9 | 139.4 | 141.8 | 34.0 | 34.2 | 165.5 |
| d5 | 99.8 | 20.1 | 4.8 | 52.9 | 436.7 | 418.4 | 10.6 | 12.7 | 23.1 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 2.02× (5) | 6.89× (5) | 2.28× (5) | 0.42× (5) | 0.40× (5) | 3.75× (5) | 3.64× (5) | 4.02× (4) |

## snb-sf0.1 — custom/extend

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| e1 | 1.4 | 1.8 | 3.1 | 3.3 | 0.3 | 0.5 | 2.0 | 2.0 | 0.0 |
| e2 | 2.2 | 1.7 | 4.6 | 2.5 | 0.6 | 0.9 | 2.2 | 2.1 | 0.4 |
| e3 | 2.9 | 2.8 | 6.7 | 4.6 | 5.2 | 5.4 | 2.2 | 2.2 | 0.3 |
| e4 | 1.0 | 1.6 | 14.3 | 0.5 | 0.2 | 0.4 | 1.5 | 1.7 | 0.0 |
| e5 | 6.5 | 8.2 | 6.0 | 5.4 | 1.9 | 2.2 | 12.5 | 12.7 | 1.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.87× (5) | 0.37× (5) | 0.88× (5) | 2.87× (5) | 1.95× (5) | 0.79× (5) | 0.78× (5) | 12.87× (5) |

## snb-sf0.1 — custom/factorization

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| fz1 | 328.5 | 92.6 | 22.4 | 91.1 | 28.7 | 29.1 | 30.1 | 30.6 | 370.5 |
| fz2 | 290.0 | 69.8 | 131.2 | 47.6 | 5.24s | 5.13s | 107.0 | 91.1 | 371.7 |
| fz3 | 184.5 | 4.6 | 14.4 | 4.9 | 21.9 | 22.2 | 13.1 | 24.1 | 126.7 |
| fz4 | 369.5 | 21.9 | 12.1 | 35.2 | 29.4 | 31.1 | 10.3 | 8.7 | 87.7 |
| fz5 | 151.3 | 83.5 | 13.8 | 17.4 | 11.2 | 11.5 | 5.6 | 5.5 | 126.4 |
| fz6 | 139.3 | 17.1 | 13.6 | 18.0 | 12.0 | 12.3 | 3.7 | 3.8 | 127.3 |
| fz7 | 65.6 | 4.4 | 5.3 | 3.7 | 0.2 | 0.4 | 1.8 | 1.5 | 1.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 8.06× (7) | 10.85× (7) | 10.05× (7) | 8.62× (7) | 7.63× (7) | 17.73× (7) | 17.50× (7) | 2.11× (7) |

## snb-sf0.1 — custom/fanout

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| f1 | 109.9 | 23.0 | 15.3 | 15.4 | 25.3 | 25.6 | 8.3 | 9.1 | 7.6 |
| f2 | 86.0 | 12.4 | 9.8 | 12.6 | 8.2 | 8.8 | 2.3 | 2.4 | 126.8 |
| f3 | 51.8 | 8.4 | 17.4 | 9.1 | 15.4 | 16.1 | 12.0 | 12.2 | 29.3 |
| f4 | 10.9 | 5.9 | 10.3 | 5.0 | 4.2 | 4.4 | 2.5 | 2.4 | 1.7 |
| f5 | 9.7 | 3.0 | 5.7 | 1.4 | 3.5 | 3.9 | 3.7 | 3.7 | 4.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 4.13× (5) | 3.21× (5) | 5.26× (5) | 4.06× (5) | 3.82× (5) | 7.56× (5) | 7.37× (5) | 2.99× (5) |

## snb-sf0.1 — custom/frontier

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| fr1 | 1.1 | 1.7 | 5.0 | 2.8 | 0.2 | 0.4 | 0.8 | 0.8 | 0.1 |
| fr10 | 2.7 | 2.2 | 5.3 | 3.1 | 0.8 | 1.1 | 1.3 | 1.3 | 1.0 |
| fr100 | 20.2 | 6.4 | 6.3 | 7.0 | 7.4 | 7.5 | 3.1 | 3.1 | 9.7 |
| fr1000 | 114.3 | 44.6 | 14.2 | 42.7 | 67.1 | 108.5 | 9.6 | 50.9 | 92.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 1.60× (4) | 1.30× (4) | 1.28× (4) | 3.12× (4) | 2.16× (4) | 3.85× (4) | 2.53× (4) | 2.78× (4) |

## snb-sf0.1 — custom/histogram

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| h1 | 27.1 | 24.9 | 4.3 | 5.8 | 60.7 | 67.0 | 3.0 | 3.1 | 74.2 |
| h2 | 186.2 | 88.3 | 8.7 | 22.6 | 13.9 | 14.2 | 8.4 | 8.2 | 318.5 |
| h3 | 201.3 | 15.1 | 10.1 | 14.9 | 19.3 | 19.8 | 3.5 | 3.5 | 207.1 |
| h4 | 282.9 | 11.0 | 10.7 | 13.0 | 2.14s | 2.16s | 2.8 | 2.7 | 196.4 |
| h5 | 37.6 | 13.7 | 7.0 | 6.3 | 11.4 | 11.9 | 3.0 | 3.1 | 113.4 |
| h6 | 48.7 | 8.7 | 6.6 | 5.7 | 8.6 | 9.4 | 3.2 | 3.0 | 31.3 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 4.79× (6) | 11.92× (6) | 9.13× (6) | 2.32× (6) | 2.21× (6) | 24.56× (6) | 24.85× (6) | 0.73× (6) |

## snb-sf0.1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| m1 | 110.3 | 2.9 | 5.1 | 2.8 | 404.3 | 402.5 | 17.3 | 20.5 | 162.9 |
| m2 | 185.8 | 25.9 | 15.5 | 10.1 | 682.3 | 706.2 | 17.5 | 17.8 | error |
| m3 | 151.2 | 18.1 | 23.1 | 17.7 | 449.9 | 458.0 | 9.8 | 9.2 | error |
| m4 | 114.8 | 15.2 | 18.9 | 8.2 | 419.3 | 410.2 | 21.9 | 24.0 | error |
| m7 | 85.8 | 14.1 | 9.9 | 1.7 | 120.1 | 150.3 | 5.8 | 5.3 | 74.9 |
| m8 | 115.9 | 15.6 | 12.5 | 1.9 | 426.9 | 436.0 | 9.6 | 10.2 | 196.7 |
| m9 | 202.0 | 20.0 | 30.0 | 2.5 | 687.7 | 697.7 | 7.0 | 7.1 | 1.08s |
| m10 | n/i | 21.2 | 14.7 | n/i | n/i | n/i | 7.7 | 8.2 | n/i |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 9.68× (7) | 9.18× (7) | 29.90× (7) | 0.33× (7) | 0.31× (7) | 11.60× (7) | 11.28× (7) | 0.54× (4) |

## snb-sf0.1 — custom/open

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| op1 | n/s | 97.7 | 47.1 | 44.2 | 1.99s | n/s | 714.5 | n/s | 131.7 |
| op2 | n/s | 100.9 | 48.2 | 44.6 | 2.00s | n/s | 772.6 | n/s | 135.4 |
| op3 | n/s | 107.4 | 49.2 | 43.5 | 2.00s | n/s | 849.9 | n/s | 139.3 |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – | – | – |

## snb-sf0.1 — custom/scan

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| sc1 | 24.5 | 2.1 | 1.0 | 0.9 | 5.6 | 7.5 | 0.5 | 4.5 | 2.9 |
| sc2 | 117.4 | 23.7 | 15.2 | 2.5 | 27.1 | 27.2 | 9.3 | 8.8 | 10.5 |
| sc3 | 143.4 | 35.4 | 18.6 | 7.5 | 28.4 | 29.5 | 27.3 | 24.9 | ~~27.1~~ ✗ |
| sc4 | 117.7 | 14.7 | 10.6 | 3.0 | 21.3 | 23.4 | 5.0 | 5.0 | 12.1 |
| sc5 | 21.9 | 5.0 | 3.6 | 3.6 | 5.5 | 5.8 | 1.7 | 1.9 | 4.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 6.05× (5) | 10.09× (5) | 22.47× (5) | 4.62× (5) | 4.21× (5) | 15.96× (5) | 10.28× (5) | 8.19× (4) |

## snb-sf0.1 — custom/sparse

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| p1 | 100.1 | 5.7 | 7.9 | 9.0 | 21.4 | 20.6 | 3.6 | 3.6 | 2.2 |
| p2 | 65.1 | 2.5 | 6.3 | 5.8 | 17.1 | 16.6 | 1.8 | 1.8 | 0.6 |
| p3 | 60.4 | 2.0 | 5.6 | 5.3 | 16.2 | 15.9 | 1.1 | 1.1 | 0.5 |
| p4 | 58.9 | 1.9 | 5.1 | 5.2 | 16.2 | 15.8 | 0.8 | 0.9 | 0.4 |
| p5 | 787.2 | 11.8 | 7.9 | 7.7 | 8.76s | 8.77s | 2.5 | 2.7 | 13.4 |
| p6 | 754.8 | 4.3 | 6.5 | 6.1 | 7.11s | 7.12s | 1.1 | 1.3 | 11.5 |
| p7 | 752.6 | 2.5 | 6.1 | 5.4 | 6.90s | 6.98s | 0.9 | 0.9 | 11.3 |
| p8 | 748.3 | 2.2 | 5.9 | 5.3 | 6.86s | 6.92s | 0.8 | 0.9 | 11.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 69.23× (8) | 36.28× (8) | 37.61× (8) | 0.64× (8) | 0.64× (8) | 167.75× (8) | 159.95× (8) | 77.98× (8) |

## snb-sf0.1 — custom/strings

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| s1 | 251.8 | 12.3 | 20.3 | error | 109.3 | 119.3 | 6.9 | 7.7 | error |
| s2 | 270.7 | 14.5 | 25.7 | 44.6 | 18.0 | 19.2 | 8.4 | 9.2 | error |
| s3 | 138.3 | 38.6 | 20.8 | 250.4 | 13.65s | 13.61s | 77.4 | 42.0 | error |
| s4 | 11.0 | 3.7 | 8.0 | 7.8 | 9.0 | 10.3 | 9.9 | 13.9 | 11.6 |
| s5 | 45.8 | ~~10.8~~ ✗ | 8.1 | 9.2 | 116.8 | 120.5 | ~~5.5~~ ✗ | ~~4.8~~ ✗ | error |
| s6 | 6.8 | 3.8 | 3.7 | 2.4 | 69.2 | 68.9 | 6.4 | 4.5 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 5.93× (5) | 4.82× (6) | 2.32× (5) | 0.50× (6) | 0.48× (6) | 4.77× (5) | 5.19× (5) | 0.95× (1) |

## snb-sf0.1 — custom/triangles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| t1 | 445.8 | 29.6 | 14.1 | 29.9 | 2.6 | 3.2 | 12.8 | 12.1 | 35.5 |
| t2 | 809.9 | 72.2 | 16.2 | 81.9 | 5.0 | 5.6 | 12.9 | 12.2 | 32.3 |
| t3 | 101.1 | 133.5 | 17.4 | 6.6 | 5.1 | 6.6 | 25.4 | 22.3 | 43.9 |
| t4 | 451.3 | 8.9 | 38.9 | 21.7 | 1.8 | 2.4 | 4.9 | 4.6 | 53.5 |
| t5 | 1.17s | 51.5 | 36.4 | 6.4 | 78.4 | 80.8 | 23.7 | 25.1 | 39.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 10.80× (5) | 20.24× (5) | 24.33× (5) | 72.79× (5) | 60.88× (5) | 33.04× (5) | 34.78× (5) | 11.27× (5) |

## snb-sf0.1 — snb-interactive

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| ic1 | 2.6 | 13.2 | 15.2 | 53.2 | 2.1 | 2.1 | 19.4 | 14.5 | error |
| ic2 | 35.2 | 7.6 | 10.5 | 20.4 | 71.8 | 72.3 | 10.8 | 11.4 | ~~0.4~~ ✗ |
| ic3 | 155.2 | 51.8 | 21.3 | 78.5 | 456.8 | 455.4 | 65.8 | 65.2 | error |
| ic4 | 34.8 | 9.6 | 9.2 | 39.1 | 73.2 | 78.9 | 34.2 | 33.8 | 8.0 |
| ic5 | 416.2 | 88.7 | 20.0 | 54.7 | 661.8 | 653.2 | 1.22s | 1.30s | error |
| ic6 | 105.0 | 21.4 | 7.4 | 16.2 | 497.5 | 483.7 | 157.7 | 199.7 | error |
| ic7 | 7.0 | 36.5 | 13.0 | 32.3 | 8.5 | 8.9 | 19.6 | 19.7 | error |
| ic8 | 2.0 | 2.8 | 8.4 | 7.3 | 2.9 | 3.2 | 3.7 | 3.8 | 0.1 |
| ic9 | 139.6 | 51.4 | 21.0 | 27.0 | 357.1 | 354.4 | 53.9 | 55.3 | ~~3.3~~ ✗ |
| is1 | 0.5 | 0.7 | 1.3 | 0.7 | 0.1 | 0.3 | 0.5 | 0.6 | 0.0 |
| is2 | 1.3 | 12.8 | 15.1 | 17.5 | 1.6 | 1.9 | 3.1 | 3.1 | ~~0.1~~ ✗ |
| is3 | 2.5 | 1.1 | 2.0 | 1.3 | 1.0 | 2.9 | 1.1 | 1.5 | 0.3 |
| is4 | 0.4 | 12.2 | 1.8 | 0.7 | 0.0 | 0.2 | 0.3 | 0.4 | 0.0 |
| is5 | 0.4 | 1.5 | 1.3 | 0.8 | 0.1 | 0.3 | 0.5 | 0.5 | 0.0 |
| is6 | 0.4 | 9.9 | 7.7 | 4.8 | 0.1 | 0.3 | 1.5 | 1.6 | 0.0 |
| is7 | 0.6 | 3.5 | 8.7 | 2.1 | 1.1 | 1.5 | 19.3 | 19.1 | 0.1 |
| ic10 | 32.7 | 37.4 | 13.0 | 44.7 | 181.4 | 179.6 | ~~2692.8~~ ✗ | ~~2629.0~~ ✗ | error |
| ic11 | 5.2 | 4.2 | 5.3 | 14.9 | 18.0 | 18.4 | 3.6 | 3.6 | 1.1 |
| ic12 | 141.9 | 39.2 | 18.3 | 1.86s | 290.8 | 292.3 | 69.3 | error | error |
| ic13 | 0.6 | 0.9 | 11.6 | 1.7 | 0.1 | 0.3 | 0.9 | 0.7 | 0.0 |
| ic14 | 51.3 | 14.5 | 197.0 | 116.1 | 115.7 | 112.4 | 35.1 | 32.3 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (21) | 0.80× (21) | 0.81× (21) | 0.56× (21) | 1.03× (21) | 0.64× (21) | 0.75× (20) | 0.69× (19) | 14.07× (10) |

## snb-sf1 — custom/boolean

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| b1 | 527.3 | 17.4 | 13.9 | 13.6 | 1.19s | 1.15s | 37.1 | 35.0 | 195.6 |
| b2 | 3.55s | 437.3 | 82.4 | 133.8 | 8.49s | 8.47s | 506.0 | 502.3 | error |
| b3 | 1.76s | 46.5 | 19.7 | 27.4 | 2.90s | 2.87s | 42.2 | 49.7 | 688.1 |
| b4 | 1.24s | 43.3 | 51.9 | 43.4 | 4.34s | 4.39s | 81.0 | 79.9 | ~~574.3~~ ✗ |
| b5 | 109.4 | 74.0 | 16.6 | 50.9 | 2.30s | 2.37s | 31.5 | 34.6 | 1.37s |
| b6 | 418.8 | 46.6 | 18.6 | 105.9 | 46.4 | 62.9 | 10.3 | 8.4 | 12.9 |
| b7 | 2.50s | 171.2 | 26.7 | 75.8 | 11.43s | 11.00s | 90.9 | 90.0 | 2.41s |
| b8 | 5.49s | 173.9 | 31.7 | 27.9 | 17.39s | 16.95s | 87.8 | 87.5 | 3.18s |
| b9 | 3.97s | 192.9 | 31.7 | 34.5 | 3.84s | 4.03s | 89.0 | 87.9 | 4.89s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 14.78× (9) | 46.67× (9) | 28.39× (9) | 0.46× (9) | 0.45× (9) | 20.67× (9) | 20.80× (9) | 1.59× (7) |

## snb-sf1 — custom/cycles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| c1 | 508.5 | 1.53s | 296.7 | 6.96s | 320.4 | 321.2 | 717.4 | 722.5 | 1.49s |
| c2 | 3.02s | 399.9 | 1.18s | 7.40s | 30.7 | 32.5 | 625.7 | 635.5 | 134.2 |
| c3 | 1.56s | 117.5 | 38.82s | 393.8 | 9.8 | 11.0 | 696.5 | 637.8 | 118.5 |
| c4 | 797.9 | 211.8 | 426.8 | 3.78s | 52.0 | 54.5 | 4.94s | 4.86s | 1.20s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 3.34× (4) | 0.76× (4) | 0.40× (4) | 24.86× (4) | 23.52× (4) | 1.05× (4) | 1.08× (4) | 2.86× (4) |

## snb-sf1 — custom/datetime

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| ts1 | 1.24s | 189.7 | 24.3 | 19.3 | 4.78s | 4.64s | 97.5 | 93.8 | error |
| ts2 | 1.34s | 177.1 | 24.0 | 20.7 | 5.09s | 4.91s | 53.0 | 92.5 | error |
| ts3 | 1.90s | 162.4 | 33.3 | n/i | 6.62s | 6.48s | 48.1 | 49.9 | error |
| ts4 | 1.68s | 134.8 | 21.7 | 17.4 | 6.36s | 6.25s | 34.0 | 31.4 | error |
| ts5 | 1.84s | 136.5 | 28.6 | 33.5 | 6.74s | 6.66s | 29.4 | 28.7 | 732.2 |
| ts6 | 1.97s | 141.8 | 25.2 | n/i | error | error | 60.2 | error | error |
| ts7 | 1.47s | 128.7 | 21.7 | 12.4 | 5.78s | 5.64s | 28.2 | 27.9 | 633.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 10.63× (7) | 63.76× (7) | 76.49× (5) | 0.27× (6) | 0.27× (6) | 35.19× (7) | 33.08× (6) | 2.42× (2) |

## snb-sf1 — custom/degrees

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| d1 | 63.4 | 10.8 | 6.6 | 38.0 | 350.0 | 345.3 | 20.8 | 16.0 | 10.7 |
| d2 | 950.9 | 54.6 | 20.8 | 15.2 | 212.5 | 268.5 | 31.5 | 30.7 | 74.1 |
| d3 | 1.85s | 481.9 | 27.0 | 173.0 | error | error | 403.1 | 376.3 | error |
| d4 | 8.69s | 4.17s | 772.3 | 4.70s | error | error | 1.26s | 1.26s | 4.86s |
| d5 | 1.37s | 42.6 | 7.0 | 240.0 | 5.47s | 5.41s | 37.0 | 36.6 | 269.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 7.66× (5) | 36.68× (5) | 6.52× (5) | 0.59× (3) | 0.55× (3) | 10.14× (5) | 10.93× (5) | 5.12× (4) |

## snb-sf1 — custom/extend

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| e1 | 1.4 | 1.9 | 4.7 | 4.0 | 0.3 | 0.6 | 1.1 | 1.3 | 0.0 |
| e2 | 4.1 | 2.1 | 5.6 | 3.4 | 1.8 | 2.0 | 2.1 | 2.1 | 1.1 |
| e3 | 7.0 | 4.6 | 9.3 | 5.5 | 20.2 | 20.2 | 4.8 | 4.7 | 0.9 |
| e4 | 0.9 | 1.7 | 15.3 | 0.6 | 0.2 | 0.4 | 2.0 | 2.0 | 0.0 |
| e5 | 35.2 | 50.8 | 10.1 | 9.8 | 16.4 | 17.2 | 51.5 | 50.9 | 9.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.96× (5) | 0.51× (5) | 1.24× (5) | 2.06× (5) | 1.54× (5) | 1.00× (5) | 0.99× (5) | 11.15× (5) |

## snb-sf1 — custom/factorization

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| fz1 | 4.21s | 162.5 | 129.6 | 644.6 | 253.0 | 243.3 | 88.8 | 88.3 | 3.17s |
| fz2 | 4.63s | 628.6 | 1.65s | 620.8 | 70.79s | 71.18s | 648.9 | 645.2 | 5.01s |
| fz3 | 3.94s | 66.9 | 205.1 | 143.5 | 278.6 | 280.6 | 3.6 | 4.5 | 5.01s |
| fz4 | 5.72s | 290.3 | 24.4 | 809.5 | 427.0 | 436.3 | 54.2 | 56.8 | ~~1625.4~~ ✗ |
| fz5 | 4.27s | 616.4 | 214.6 | 290.0 | 209.9 | 204.8 | 37.4 | 37.3 | 3.75s |
| fz6 | 3.50s | 50.0 | 220.5 | 311.3 | 224.7 | 221.6 | 33.2 | 32.7 | 3.77s |
| fz7 | 765.5 | 5.6 | 12.8 | 43.7 | 1.1 | 1.2 | 2.2 | 3.4 | 23.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 28.36× (7) | 25.86× (7) | 11.55× (7) | 12.47× (7) | 12.27× (7) | 107.55× (7) | 97.35× (7) | 1.79× (6) |

## snb-sf1 — custom/fanout

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| f1 | 1.12s | 205.3 | 36.9 | 90.3 | 190.4 | 198.2 | 63.2 | 62.8 | 71.4 |
| f2 | 2.29s | 42.7 | 126.2 | 232.5 | 160.9 | 168.3 | 21.7 | 21.9 | 3.79s |
| f3 | 763.8 | 58.5 | 117.4 | 92.1 | 248.9 | 255.3 | 81.2 | 81.2 | 375.9 |
| f4 | 132.4 | 19.9 | 72.8 | 33.2 | 140.1 | 142.2 | 13.3 | 13.5 | 49.2 |
| f5 | 52.7 | 10.2 | 18.2 | 5.3 | 21.2 | 22.6 | 13.9 | 14.1 | 23.1 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 10.56× (5) | 7.17× (5) | 8.35× (5) | 3.60× (5) | 3.47× (5) | 14.63× (5) | 14.53× (5) | 2.60× (5) |

## snb-sf1 — custom/frontier

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| fr1 | 1.9 | 1.6 | 5.7 | 3.0 | 0.5 | 0.7 | 1.2 | 1.2 | 0.4 |
| fr10 | 10.2 | 2.4 | 7.3 | 4.2 | 4.3 | 4.5 | 2.9 | 2.9 | 4.1 |
| fr100 | 92.0 | 6.4 | 11.6 | 16.0 | 40.1 | 38.8 | 9.2 | 9.7 | 40.8 |
| fr1000 | 931.3 | 39.1 | 33.4 | 129.8 | 372.0 | 406.1 | 26.2 | 67.4 | 409.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 6.43× (4) | 3.20× (4) | 2.82× (4) | 2.64× (4) | 2.38× (4) | 6.74× (4) | 5.23× (4) | 2.74× (4) |

## snb-sf1 — custom/histogram

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| h1 | 919.3 | 115.3 | 7.6 | 16.5 | 1.56s | 1.58s | 34.7 | 34.3 | 2.29s |
| h2 | 4.97s | 748.4 | 73.8 | 404.0 | 357.9 | 367.0 | 83.8 | 57.1 | 10.69s |
| h3 | 5.18s | 43.8 | 140.6 | 267.4 | 450.8 | 467.6 | 23.9 | 22.3 | 7.65s |
| h4 | 7.81s | 26.8 | 162.4 | 222.4 | 66.13s | 65.51s | 32.4 | 23.9 | 6.36s |
| h5 | 727.3 | 45.9 | 59.8 | 15.0 | 238.2 | 253.5 | 13.4 | 12.8 | 3.09s |
| h6 | 535.8 | 25.9 | 23.9 | 26.3 | 46.0 | 45.9 | 16.9 | 16.5 | 377.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 29.05× (6) | 39.69× (6) | 27.77× (6) | 2.71× (6) | 2.65× (6) | 72.20× (6) | 83.03× (6) | 0.61× (6) |

## snb-sf1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| m1 | 1.15s | 6.7 | 11.6 | 19.3 | 4.42s | 4.51s | 9.3 | 9.5 | 1.50s |
| m2 | 1.78s | 220.7 | 30.8 | 24.2 | 7.96s | 7.47s | 157.1 | 126.8 | error |
| m3 | 1.66s | 132.6 | 29.5 | 33.0 | 7.34s | 7.35s | 66.7 | 57.1 | error |
| m4 | 1.39s | 158.4 | 40.1 | 96.9 | 5.27s | 5.29s | 123.8 | 121.2 | error |
| m7 | 953.6 | 128.2 | 22.0 | 10.0 | 3.54s | 3.51s | 29.8 | 33.0 | 795.5 |
| m8 | 1.24s | 129.3 | 24.7 | 9.9 | 6.16s | 6.15s | 78.9 | 78.4 | 2.10s |
| m9 | 2.15s | 145.0 | 35.5 | 13.6 | 9.30s | 9.15s | 39.0 | 38.4 | 11.07s |
| m10 | n/i | 187.3 | 21.9 | n/i | n/i | n/i | 42.6 | 44.5 | n/i |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 14.88× (7) | 54.75× (7) | 66.98× (7) | 0.24× (7) | 0.24× (7) | 27.16× (7) | 28.31× (7) | 0.57× (4) |

## snb-sf1 — custom/open

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| op1 | n/s | 103.3 | 48.9 | 218.3 | 28.21s | n/s | 738.3 | n/s | 281.2 |
| op2 | n/s | 105.5 | 48.2 | 193.7 | 28.22s | n/s | 795.1 | n/s | 286.7 |
| op3 | n/s | 113.0 | 50.7 | 199.4 | 28.20s | n/s | 895.0 | n/s | 290.9 |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – | – | – |

## snb-sf1 — custom/scan

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| sc1 | 219.8 | 2.9 | 1.0 | 3.8 | 46.4 | 57.0 | 0.9 | 1.1 | 35.1 |
| sc2 | 1.12s | 218.3 | 37.2 | 14.8 | 198.5 | 204.2 | 72.2 | 67.6 | 94.0 |
| sc3 | 1.45s | 269.5 | 40.6 | 39.9 | 213.5 | 215.1 | 90.7 | 90.5 | ~~582.9~~ ✗ |
| sc4 | 1.22s | 123.7 | 21.6 | 12.6 | 162.0 | 174.6 | 27.0 | 27.0 | 130.3 |
| sc5 | 237.8 | 10.3 | 9.5 | 10.2 | 20.6 | 20.9 | 8.0 | 7.9 | 88.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 13.64× (5) | 50.29× (5) | 51.54× (5) | 6.91× (5) | 6.47× (5) | 37.90× (5) | 36.95× (5) | 6.59× (4) |

## snb-sf1 — custom/sparse

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| p1 | 2.08s | 80.7 | 22.6 | 55.6 | 97.0 | 96.8 | 18.0 | 18.5 | 42.2 |
| p2 | 1.05s | 25.0 | 10.5 | 16.9 | 94.4 | 91.7 | 6.3 | 6.4 | 7.8 |
| p3 | 937.7 | 16.8 | 9.4 | 13.3 | 89.1 | 86.8 | 4.5 | 4.7 | 4.3 |
| p4 | 926.6 | 15.0 | 9.2 | 12.2 | 84.7 | 81.0 | 3.8 | 4.1 | 3.8 |
| p5 | 18.38s | 48.4 | 20.8 | 62.7 | timeout | timeout | 22.4 | 20.6 | 193.3 |
| p6 | 17.40s | 15.6 | 10.9 | 18.9 | 251.05s | 253.88s | 4.9 | 4.7 | 159.9 |
| p7 | 17.32s | 5.8 | 9.8 | 14.5 | 243.11s | 245.16s | 2.2 | 2.3 | 156.0 |
| p8 | 17.34s | 4.4 | 9.5 | 13.4 | 240.98s | 244.34s | 1.9 | 1.8 | 155.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 256.15× (8) | 378.37× (8) | 218.44× (8) | 1.38×* (7) | 1.40×* (7) | 820.44× (8) | 819.00× (8) | 120.69× (8) |

\* Counting timeouts as the time limit: relate 0.94× (8); relate-bolt 0.95× (8).

## snb-sf1 — custom/strings

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| s1 | 3.00s | 52.5 | 43.0 | error | 2.12s | 2.24s | 30.6 | 30.1 | error |
| s2 | 3.20s | 55.0 | 27.9 | 405.1 | 237.0 | 258.3 | 65.6 | 63.9 | error |
| s3 | 3.94s | 374.8 | 38.5 | 2.07s | timeout | timeout | 1.45s | 1.45s | error |
| s4 | 40.2 | 3.9 | 11.7 | 10.7 | 6.72s | 6.78s | 10.6 | 9.1 | 29.6 |
| s5 | 463.1 | ~~42.8~~ ✗ | 9.0 | 66.4 | 1.27s | 1.32s | ~~27.2~~ ✗ | ~~27.8~~ ✗ | error |
| s6 | 82.8 | 9.1 | 8.0 | 7.7 | 878.2 | 852.0 | 14.4 | 13.3 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 20.11× (5) | 33.87× (6) | 5.32× (5) | 0.33×* (5) | 0.32×* (5) | 12.31× (5) | 13.01× (5) | 1.36× (1) |

\* Counting timeouts as the time limit: relate 0.19× (6); relate-bolt 0.19× (6).

## snb-sf1 — custom/triangles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| t1 | 15.34s | 537.8 | 311.1 | 621.2 | 34.9 | 40.1 | 113.1 | 116.7 | 855.7 |
| t2 | 30.68s | 802.5 | 229.9 | 2.21s | 72.1 | 81.1 | 109.8 | 111.2 | 785.4 |
| t3 | 2.18s | 822.0 | 48.0 | 140.7 | 109.4 | 125.5 | 393.2 | 394.8 | 1.07s |
| t4 | 9.23s | 21.5 | 1.26s | 126.7 | 31.7 | 38.0 | 19.5 | 21.5 | 187.9 |
| t5 | 8.94s | 522.7 | 120.7 | 164.5 | 246.6 | 298.7 | 253.3 | 260.0 | 454.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 29.22× (5) | 43.83× (5) | 29.16× (5) | 131.57× (5) | 112.87× (5) | 81.14× (5) | 78.35× (5) | 16.90× (5) |

## snb-sf1 — snb-interactive

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| ic1 | 15.3 | 25.3 | 20.1 | 62.6 | 13.4 | 13.7 | 26.6 | 25.9 | error |
| ic2 | 151.9 | 27.0 | 19.9 | 184.6 | 410.7 | 433.1 | 32.0 | 32.2 | ~~3.6~~ ✗ |
| ic3 | 1.45s | 327.6 | 43.2 | 236.0 | 4.95s | 5.08s | 476.8 | 486.8 | error |
| ic4 | 179.1 | 31.8 | 15.7 | 160.2 | 490.1 | 510.9 | 31.6 | 30.3 | 43.8 |
| ic5 | 10.38s | 682.3 | 45.9 | 233.9 | 8.28s | 8.60s | 21.52s | 18.38s | error |
| ic6 | 1.07s | 80.8 | 11.5 | 88.1 | 4.67s | 4.72s | 691.7 | 707.5 | error |
| ic7 | 41.2 | 270.0 | 21.6 | 82.0 | 44.8 | 47.0 | 106.8 | 124.3 | error |
| ic8 | 6.1 | 7.0 | 12.0 | 13.5 | 18.1 | 19.8 | 9.9 | 10.1 | 0.2 |
| ic9 | 1.32s | 306.9 | 34.8 | 261.5 | 3.83s | 3.92s | 348.5 | 373.6 | ~~38.6~~ ✗ |
| is1 | 0.5 | 0.7 | 1.4 | 0.8 | 0.1 | 0.3 | 0.6 | 0.6 | 0.0 |
| is2 | 3.0 | 7.8 | 28.3 | 46.0 | 6.0 | 6.7 | 8.9 | 11.4 | ~~0.1~~ ✗ |
| is3 | 11.1 | 2.9 | 2.3 | 1.7 | 2.7 | 7.4 | 3.2 | 3.6 | 0.7 |
| is4 | 0.4 | 42.0 | 1.9 | 0.7 | 0.0 | 0.2 | 0.4 | 0.3 | 0.0 |
| is5 | 0.4 | 4.2 | 1.3 | 0.8 | 0.1 | 0.3 | 0.5 | 0.5 | 0.0 |
| is6 | 0.4 | 79.7 | 15.7 | 6.6 | 0.1 | 0.3 | 3.8 | 3.6 | 0.0 |
| is7 | 0.6 | 5.3 | 11.8 | 1.9 | 2.9 | 3.1 | 155.2 | 155.3 | 0.1 |
| ic10 | 326.7 | 159.5 | 17.6 | 94.8 | 4.21s | 4.24s | error | error | error |
| ic11 | 30.8 | 9.7 | 6.6 | 42.0 | 108.6 | 109.6 | 7.0 | 6.9 | 5.5 |
| ic12 | 1.02s | 116.3 | 40.0 | 9.64s | 1.30s | 1.31s | 279.7 | error | error |
| ic13 | 0.6 | 1.4 | 35.1 | 1.7 | 0.2 | 0.4 | 0.9 | 0.8 | 0.0 |
| ic14 | 847.3 | 71.7 | 5.88s | 254.6 | 2.29s | 2.34s | 211.3 | 224.3 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (21) | 1.03× (21) | 1.78× (21) | 0.97× (21) | 0.90× (21) | 0.58× (21) | 0.97× (20) | 0.90× (19) | 14.83× (10) |

## finbench-sf0.1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| m5 | 68.2 | 14.2 | 6.9 | 3.9 | 178.8 | 176.6 | 38.7 | 37.8 | 23.7 |
| m6 | n/i | 9.7 | 6.2 | n/i | n/i | n/i | 28.4 | 31.3 | n/i |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 4.81× (1) | 9.81× (1) | 17.64× (1) | 0.38× (1) | 0.39× (1) | 1.76× (1) | 1.80× (1) | 2.87× (1) |

## finbench-sf0.1 — custom/timepaths

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| tp1 | 299.0 | 9.5 | 8.1 | ~~8.5~~ ✗ | 270.3 | 261.2 |  |  |  |
| tp2 | 548.5 | 20.9 | 10.1 | ~~12.7~~ ✗ | 616.0 | 596.7 |  |  |  |
| tp3 | 215.5 | 10.4 | 8.0 | 8.6 | 186.9 | 181.8 |  |  |  |
| tp4 | n/i | 11.9 ? | 13.3 ? | n/i | n/i | n/i |  |  |  |
| tp5 | 114.3 | 20.9 | 9.0 | 8.8 | 182.2 | 181.3 |  |  |  |
| tp6 | 195.3 | 26.9 | 10.7 | 12.6 | 16.4 | 16.8 |  |  |  |
| tp7 | 162.3 | 6.2 | 6.7 | 7.2 | 113.6 | 111.4 |  |  |  |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 16.16× (6) | 25.89× (6) | 18.29× (4) | 1.52× (6) | 1.54× (6) | – | – | – |

## finbench-sf0.1 — finbench

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| tcr1 | 2.0 | 5.3 | 3.7 | 27.5 | 0.4 | 0.6 | 4.9 | 4.2 | error |
| tcr2 | 1.0 | 7.3 | 4.6 | 34.3 | 455.1 | 476.2 | 11.0 | 10.4 | error |
| tcr3 | 1.1 | 2.0 | 3.2 | 21.3 | 0.0 | 0.3 | 1.3 | 1.2 | 0.0 |
| tcr4 | 0.9 | 4.2 | 3.1 | 18.8 | 0.1 | 0.3 | 4.5 | 4.2 | error |
| tcr5 | 0.8 | 5.3 | 3.8 | 39.9 | 1.1 | 1.3 | 3.1 | 3.6 | error |
| tcr6 | 1.1 | 1.7 | 2.7 | 6.4 | 0.2 | 0.4 | 3.9 | 3.9 | error |
| tcr7 | 0.9 | 2.4 | 2.6 | 7.0 | 0.1 | 0.3 | 1.7 | 2.2 | error |
| tcr8 | 0.8 | 8.3 | 5.0 | 25.2 | 0.5 | 0.7 | 2.1 | 3.2 | error |
| tcr9 | 0.9 | 5.1 | 3.3 | 13.6 | 0.2 | 0.4 | 2.7 | 3.6 | error |
| tsr1 | 0.7 | 0.7 | 0.6 | 0.6 | 0.0 | 0.2 | 2.2 | 1.9 | 0.0 |
| tsr2 | 2.9 | 2.6 | 2.5 | 8.5 | 0.5 | 0.7 | 1.9 | 1.7 | error |
| tsr3 | 0.9 | 2.9 | 2.1 | 7.6 | 0.5 | 0.7 | 1.9 | 2.1 | error |
| tsr4 | 2.9 | 1.0 | 1.3 | 4.0 | 0.4 | 0.7 | 1.0 | 0.9 | error |
| tsr5 | 0.8 | 1.0 | 1.4 | 3.9 | 0.4 | 0.7 | 0.9 | 0.8 | error |
| tsr6 | 0.7 | 0.9 | 2.9 | 3.8 | 0.4 | 0.6 | 1.1 | 0.9 | 0.1 |
| tcr10 | 2.0 | 4.3 | 3.3 | 25.7 | 0.2 | 0.4 | 7.6 | 6.5 | error |
| tcr11 | 1.3 | 3.7 | 2.7 | 7.8 | 0.2 | 0.4 | 9.7 | 7.9 | error |
| tcr12 | 1.1 | 1.1 | 3.7 | 3.4 | 0.1 | 0.3 | 1.0 | 0.9 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (18) | 0.44× (18) | 0.43× (18) | 0.12× (18) | 3.52× (18) | 1.65× (18) | 0.44× (18) | 0.45× (18) | 21.61× (3) |

## finbench-sf1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| m5 | 614.9 | 33.1 | 35.5 | 10.6 | 1.96s | 1.98s | 65.8 | 63.3 | 255.9 |
| m6 | n/i | 23.4 | 33.4 | n/i | n/i | n/i | 47.0 | 44.4 | n/i |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 18.57× (1) | 17.33× (1) | 57.79× (1) | 0.31× (1) | 0.31× (1) | 9.35× (1) | 9.71× (1) | 2.40× (1) |

## finbench-sf1 — custom/timepaths

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| tp1 | 2.70s | 17.4 | 40.6 | ~~24.5~~ ✗ | 3.05s | 3.01s |  |  |  |
| tp2 | 4.76s | 36.1 | 65.7 | ~~45.0~~ ✗ | 7.00s | 6.90s |  |  |  |
| tp3 | 1.95s | 18.6 | 44.9 | ~~18.3~~ ✗ | 2.01s | 1.99s |  |  |  |
| tp4 | n/i | 21.3 ? | 94.7 ? | n/i | n/i | n/i |  |  |  |
| tp5 | 1.08s | 26.6 | 35.3 | 25.7 | 1.91s | 1.91s |  |  |  |
| tp6 | 1.66s | 40.3 | 49.5 | 30.2 | 278.5 | 268.7 |  |  |  |
| tp7 | 1.28s | 14.8 | 28.0 | 16.2 | 1.25s | 1.24s |  |  |  |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 82.40× (6) | 46.33× (6) | 56.85× (3) | 1.13× (6) | 1.14× (6) | – | – | – |

## finbench-sf1 — finbench

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| tcr1 | 1.9 | 6.3 | 4.1 | 30.6 | 0.6 | 0.8 | 7.7 | 7.0 | error |
| tcr2 | 1.2 | 8.1 | 5.3 | 36.6 | 6.35s | 6.56s | 2.2 | 2.3 | error |
| tcr3 | 1.1 | 2.0 | 4.2 | 255.7 | 0.0 | 0.3 | 1.2 | 1.1 | 0.0 |
| tcr4 | 0.8 | 5.8 | 3.8 | 18.3 | 0.1 | 0.3 | 3.4 | 3.9 | error |
| tcr5 | 1.0 | 6.9 | 4.7 | 45.3 | 2.0 | 2.2 | 6.3 | 6.1 | error |
| tcr6 | 0.8 | 1.8 | 2.7 | 6.2 | 0.2 | 0.4 | 1.8 | 2.0 | error |
| tcr7 | 0.9 | 2.4 | 3.1 | 7.1 | 0.1 | 0.4 | 2.0 | 2.3 | error |
| tcr8 | 0.7 | 8.4 | 6.1 | 31.7 | 0.5 | 0.8 | 3.2 | 4.4 | error |
| tcr9 | 0.8 | 5.0 | 3.7 | 13.6 | 0.2 | 0.4 | 5.5 | 4.0 | error |
| tsr1 | 0.7 | 0.7 | 0.7 | 0.6 | 0.0 | 0.2 | 0.4 | 0.6 | 0.0 |
| tsr2 | 2.2 | 2.6 | 3.0 | 9.0 | 0.7 | 1.0 | 3.1 | 2.1 | error |
| tsr3 | 1.3 | 3.0 | 2.6 | 8.7 | 1.1 | 1.3 | 3.5 | 2.6 | error |
| tsr4 | 4.9 | 1.2 | 1.5 | 3.6 | 0.6 | 0.9 | 0.7 | 0.9 | error |
| tsr5 | 1.1 | 1.2 | 1.9 | 4.4 | 0.8 | 1.1 | 0.7 | 0.9 | error |
| tsr6 | 1.1 | 1.4 | 3.7 | 4.4 | 1.4 | 1.6 | 0.9 | 1.1 | 0.1 |
| tcr10 | 1.9 | 4.6 | 3.5 | 25.2 | 0.2 | 0.4 | 5.8 | 5.8 | error |
| tcr11 | 1.4 | 3.2 | 2.8 | 9.2 | 0.2 | 0.4 | 2.0 | 2.2 | error |
| tcr12 | 1.1 | 1.1 | 4.2 | 3.4 | 0.1 | 0.3 | 1.2 | 1.1 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (18) | 0.43× (18) | 0.39× (18) | 0.11× (18) | 2.51× (18) | 1.23× (18) | 0.56× (18) | 0.55× (18) | 19.92× (3) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | ladybug4j | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 5: (1178, 'I', 1063, 107963) vs (1178, 'I', 1063, 107974) |
| snb-sf0.1 | ladybug4j | snb-interactive/ic10 | ok | mismatch vs neo4j-community: b0: row 0: (-133, 'Thies', 'Albaye Papa', 'female', 32985348833838, 'Faye') vs (-1, 'Davao_City', 'Luis', 'male', 28587302322758, 'Reyes') |
| snb-sf0.1 | ladybug4j-bolt | custom/datetime/ts6 | error | BoltError: unexpected response for PULL: Err(UnknownType("b\"\\xb3I\\xcaK\\xbd'\\x82\\xca#9\\xf1\\xc0\\0\\xb3I\\xcaP\\xb6\\xb3~\\xca\\x10\\xb0v\\0\\0\"")) |
| snb-sf0.1 | ladybug4j-bolt | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 5: (1178, 'I', 1063, 107963) vs (1178, 'I', 1063, 107974) |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic10 | ok | mismatch vs neo4j-community: b0: row 0: (-133, 'Thies', 'Albaye Papa', 'female', 32985348833838, 'Faye') vs (-1, 'Davao_City', 'Luis', 'male', 28587302322758, 'Reyes') |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic12 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
| snb-sf1 | ladybug4j | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 2: (13101, 'K', 1601, 1193132) vs (13101, 'K', 1601, 1193153) |
| snb-sf1 | ladybug4j | snb-interactive/ic10 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 60 of pipeline 13 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: memory limit  |
| snb-sf1 | ladybug4j-bolt | custom/datetime/ts6 | error | BoltError: unexpected response for PULL: Err(UnknownType("b\"\\xb3I\\xcaK\\xbb\\xcd\\x1c\\xca+U#\\xc0\\0\\xb3I\\xcaP\\xb6\\xb3\\x8a\\xca\\x0b4\\xa7\\0\\0\"")) |
| snb-sf1 | ladybug4j-bolt | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 2: (13101, 'K', 1601, 1193132) vs (13101, 'K', 1601, 1193153) |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic10 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.TransactionMemoryLimit" } |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic12 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
| snb-sf0.1 | neug | custom/boolean/b2 | error | RuntimeError: Failed to execute query: MATCH (p:Person)-[:LIKES]->(m:Post:Comment)-[:HAS_CREATOR]->(c:Person) WHERE (p.gender = c.gender) XOR (p.browserUsed = m.browserUsed) XOR (m.length > 100) RETUR |
| snb-sf0.1 | neug | custom/boolean/b4 | ok | mismatch vs neo4j-community: b0: row 0: (0, 80565, 911, 80565, 80565) vs (43213, 54269, -41533, 11056, 11056) |
| snb-sf0.1 | neug | custom/datetime/ts1 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH c.creationDate AS ts RETURN date_part('year', ts) AS year, date_part('month', ts) AS month, count(*) AS comment |
| snb-sf0.1 | neug | custom/datetime/ts2 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH c.creationDate AS ts, p.birthday AS b WITH date_part('dayofweek', ts) AS dow, date_part('week', ts) AS week, da |
| snb-sf0.1 | neug | custom/datetime/ts3 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH date_trunc('month', c.creationDate) AS month,      date_trunc('week', c.creationDate) AS week,      date_trunc( |
| snb-sf0.1 | neug | custom/datetime/ts4 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH CAST(c.creationDate AS DATE) AS d, p.birthday AS b RETURN count(*) AS comments,        sum(d - b) AS sumAgeDays |
| snb-sf0.1 | neug | custom/datetime/ts6 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH epoch_ms(to_epoch_ms(c.creationDate) + 19800000) AS shifted RETURN date_part('hour', shifted) AS hour, count(*) |
| snb-sf0.1 | neug | custom/degrees/d3 | error | RuntimeError: Failed to execute query: MATCH (n:Post) OPTIONAL MATCH (n)<-[:LIKES]-(x:Person) WITH n, count(x) AS d RETURN 'Post<-LIKES' AS degreeOf, count(*) AS nodes, avg(d) AS avgDegree, max(d) AS  |
| snb-sf0.1 | neug | custom/math/m2 | error | RuntimeError: Failed to execute query: // Ladybug: round() needs an explicit digits argument; round(x, 0) = Neo4j round(x) (half up, x >= 0 here). MATCH (m:Post:Comment)-[:HAS_CREATOR]->(p:Person) RET |
| snb-sf0.1 | neug | custom/math/m3 | error | RuntimeError: Failed to execute query: // Ladybug has no exp(): e^x is written with the power operator and the double constant e. MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) RETURN p.browserUsed AS b |
| snb-sf0.1 | neug | custom/math/m4 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:REPLY_OF]->(m:Post:Comment) WHERE abs(c.length - m.length) <= sqrt(m.length) * 2.0 RETURN count(*) AS replies, sum(abs(c.length - m.length) / |
| snb-sf0.1 | neug | custom/scan/sc3 | ok | mismatch vs neo4j-community: b0: row 0: ('yes', 324221, '', 324221) vs ('yes', 324221, '/abs Cold Sweat is a 1970 film starring Charles Bronson, directed by Terence Young. It is based on the 1959 nove |
| snb-sf0.1 | neug | custom/strings/s1 | error | RuntimeError: Failed to execute query: MATCH (m:Post:Comment)-[:HAS_CREATOR]->(p:Person) WHERE m.content =~ '.*[0-9]{4}.*' RETURN count(*) AS messages, count(DISTINCT p) AS creators . Error code: 3000 |
| snb-sf0.1 | neug | custom/strings/s2 | error | RuntimeError: Failed to execute query: MATCH (a:Person)-[:KNOWS]-(b:Person)<-[:HAS_CREATOR]-(c:Comment) WHERE c.content =~ '(?i).*(war\|battle\|army\|empire).*' RETURN a.browserUsed AS browser, count( |
| snb-sf0.1 | neug | custom/strings/s3 | error | RuntimeError: Failed to execute query: MATCH (a:Person)-[:KNOWS]-(b:Person)<-[:HAS_CREATOR]-(c:Comment) WHERE c.content STARTS WITH 'About '   AND (c.content CONTAINS ' of ' OR c.content ENDS WITH '.' |
| snb-sf0.1 | neug | custom/strings/s5 | error | RuntimeError: Failed to execute query: // Ladybug's substring is 1-based (Neo4j: 0-based): start 7 here = start 6 in the reference. MATCH (c:Comment) WHERE c.content STARTS WITH 'About ' WITH substrin |
| snb-sf0.1 | neug | custom/strings/s6 | error | RuntimeError: Failed to execute query: MATCH (a:Person)-[:KNOWS]-(b:Person) WHERE (a.lastName + ', ' + a.firstName) < (b.lastName + ', ' + b.firstName)   AND (b.firstName + ' ' + b.lastName) CONTAINS  |
| snb-sf0.1 | neug | snb-interactive/ic1 | error | RuntimeError: Failed to execute query: MATCH (p:Person {id: $personId})-[path:KNOWS* SHORTEST 1..3]-(friend:Person {firstName: $firstName})        WHERE NOT p=friend        WITH min(length(path)) AS d |
| snb-sf0.1 | neug | snb-interactive/ic10 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $personId})-[:KNOWS*2..2]-(friend:Person),        (friend)-[:IS_LOCATED_IN]->(city:City) WHERE NOT friend=person AND       NOT EXISTS { |
| snb-sf0.1 | neug | snb-interactive/ic12 | error | RuntimeError: Failed to execute query: // Q12. Expert search /* :params { personId: 10995116278009, tagClassName: "Monarch" } */ MATCH (tag:Tag)-[:HAS_TYPE\|IS_SUBCLASS_OF*0..]->(baseTagClass:TagClass |
| snb-sf0.1 | neug | snb-interactive/ic14 | error | RuntimeError: Failed to execute query: MATCH (person1:Person {id: $person1Id})-[path:KNOWS* ALL SHORTEST 1..30]-(person2:Person {id: $person2Id}) WITH list_concat(list_concat([person1.id], properties( |
| snb-sf0.1 | neug | snb-interactive/ic2 | ok | mismatch vs neo4j-community: b0: row 0: ('Abdou', 15393162789916, 'Dia', '', '2011-08-29T16:12:15.784000', 618475579820) vs ('Abdou', 15393162789916, 'Dia', 'photo618475579820.jpg', '2011-08-29T16:12: |
| snb-sf0.1 | neug | snb-interactive/ic3 | error | RuntimeError: Failed to execute query: // Q3. Friends and friends of friends that have been to given countries /* :params {   personId: 6597069766734,   countryXName: "Angola",   countryYName: "Colomb |
| snb-sf0.1 | neug | snb-interactive/ic5 | error | RuntimeError: Failed to execute query: // Q5. New groups /* :params { personId: 6597069766734, minDate: 1288612800000 } */ MATCH (person:Person { id: $personId })-[:KNOWS*1..2]-(otherPerson) WHERE     |
| snb-sf0.1 | neug | snb-interactive/ic6 | error | RuntimeError: Failed to execute query: // Q6. Tag co-occurrence /* :params { personId: 4398046511333, tagName: "Carl_Gustaf_Emil_Mannerheim" } */ MATCH (knownTag:Tag { name: $tagName }) WITH knownTag. |
| snb-sf0.1 | neug | snb-interactive/ic7 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $personId})<-[:HAS_CREATOR]-(message:Post:Comment)<-[like:LIKES]-(liker:Person)     WITH liker, person, max(like.creationDate) AS likeT |
| snb-sf0.1 | neug | snb-interactive/ic9 | ok | mismatch vs neo4j-community: b0: row 0: ('', '2011-08-29T18:44:23.717000', 618475326505, 'Binh', 1428, 'Nguyen') vs ('About Che Guevara, g the insurgents, was promoted to sAbout Victor Hugo, tic trend |
| snb-sf0.1 | neug | snb-interactive/is2 | ok | mismatch vs neo4j-community: b2: row 0: ('', '2012-11-28T10:34:34.032000', 1168231346148, 'K.', 10995116279024, 'Bose', 1168231346148) vs ('About Benicio del Toro, hird Puerto Rican to win an Academy  |
| snb-sf1 | neug | custom/boolean/b2 | error | RuntimeError: Failed to execute query: MATCH (p:Person)-[:LIKES]->(m:Post:Comment)-[:HAS_CREATOR]->(c:Person) WHERE (p.gender = c.gender) XOR (p.browserUsed = m.browserUsed) XOR (m.length > 100) RETUR |
| snb-sf1 | neug | custom/boolean/b4 | ok | mismatch vs neo4j-community: b0: row 0: (0, 517230, 9431, 517230, 517230) vs (264953, 386191, -247780, 121238, 121238) |
| snb-sf1 | neug | custom/datetime/ts1 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH c.creationDate AS ts RETURN date_part('year', ts) AS year, date_part('month', ts) AS month, count(*) AS comment |
| snb-sf1 | neug | custom/datetime/ts2 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH c.creationDate AS ts, p.birthday AS b WITH date_part('dayofweek', ts) AS dow, date_part('week', ts) AS week, da |
| snb-sf1 | neug | custom/datetime/ts3 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH date_trunc('month', c.creationDate) AS month,      date_trunc('week', c.creationDate) AS week,      date_trunc( |
| snb-sf1 | neug | custom/datetime/ts4 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH CAST(c.creationDate AS DATE) AS d, p.birthday AS b RETURN count(*) AS comments,        sum(d - b) AS sumAgeDays |
| snb-sf1 | neug | custom/datetime/ts6 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH epoch_ms(to_epoch_ms(c.creationDate) + 19800000) AS shifted RETURN date_part('hour', shifted) AS hour, count(*) |
| snb-sf1 | neug | custom/degrees/d3 | error | RuntimeError: Failed to execute query: MATCH (n:Post) OPTIONAL MATCH (n)<-[:LIKES]-(x:Person) WITH n, count(x) AS d RETURN 'Post<-LIKES' AS degreeOf, count(*) AS nodes, avg(d) AS avgDegree, max(d) AS  |
| snb-sf1 | neug | custom/factorization/fz4 | ok | mismatch vs neo4j-community: b0: row 0: (58.3019213, 63370736, -600331634) vs (58.3019213, 63370736, 3694635662) |
| snb-sf1 | neug | custom/math/m2 | error | RuntimeError: Failed to execute query: // Ladybug: round() needs an explicit digits argument; round(x, 0) = Neo4j round(x) (half up, x >= 0 here). MATCH (m:Post:Comment)-[:HAS_CREATOR]->(p:Person) RET |
| snb-sf1 | neug | custom/math/m3 | error | RuntimeError: Failed to execute query: // Ladybug has no exp(): e^x is written with the power operator and the double constant e. MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) RETURN p.browserUsed AS b |
| snb-sf1 | neug | custom/math/m4 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:REPLY_OF]->(m:Post:Comment) WHERE abs(c.length - m.length) <= sqrt(m.length) * 2.0 RETURN count(*) AS replies, sum(abs(c.length - m.length) / |
| snb-sf1 | neug | custom/scan/sc3 | ok | mismatch vs neo4j-community: b0: row 0: ('¿Dónde Estás Corazón? is a song by Colombian musician Shakira, originally released as a single in 1995.¿Dónde Estás Corazón? is a song by Colombian musician S |
| snb-sf1 | neug | custom/strings/s1 | error | RuntimeError: Failed to execute query: MATCH (m:Post:Comment)-[:HAS_CREATOR]->(p:Person) WHERE m.content =~ '.*[0-9]{4}.*' RETURN count(*) AS messages, count(DISTINCT p) AS creators . Error code: 3000 |
| snb-sf1 | neug | custom/strings/s2 | error | RuntimeError: Failed to execute query: MATCH (a:Person)-[:KNOWS]-(b:Person)<-[:HAS_CREATOR]-(c:Comment) WHERE c.content =~ '(?i).*(war\|battle\|army\|empire).*' RETURN a.browserUsed AS browser, count( |
| snb-sf1 | neug | custom/strings/s3 | error | RuntimeError: Failed to execute query: MATCH (a:Person)-[:KNOWS]-(b:Person)<-[:HAS_CREATOR]-(c:Comment) WHERE c.content STARTS WITH 'About '   AND (c.content CONTAINS ' of ' OR c.content ENDS WITH '.' |
| snb-sf1 | neug | custom/strings/s5 | error | RuntimeError: Failed to execute query: // Ladybug's substring is 1-based (Neo4j: 0-based): start 7 here = start 6 in the reference. MATCH (c:Comment) WHERE c.content STARTS WITH 'About ' WITH substrin |
| snb-sf1 | neug | custom/strings/s6 | error | RuntimeError: Failed to execute query: MATCH (a:Person)-[:KNOWS]-(b:Person) WHERE (a.lastName + ', ' + a.firstName) < (b.lastName + ', ' + b.firstName)   AND (b.firstName + ' ' + b.lastName) CONTAINS  |
| snb-sf1 | neug | snb-interactive/ic1 | error | RuntimeError: Failed to execute query: MATCH (p:Person {id: $personId})-[path:KNOWS* SHORTEST 1..3]-(friend:Person {firstName: $firstName})        WHERE NOT p=friend        WITH min(length(path)) AS d |
| snb-sf1 | neug | snb-interactive/ic10 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $personId})-[:KNOWS*2..2]-(friend:Person),        (friend)-[:IS_LOCATED_IN]->(city:City) WHERE NOT friend=person AND       NOT EXISTS { |
| snb-sf1 | neug | snb-interactive/ic12 | error | RuntimeError: Failed to execute query: // Q12. Expert search /* :params { personId: 10995116278009, tagClassName: "Monarch" } */ MATCH (tag:Tag)-[:HAS_TYPE\|IS_SUBCLASS_OF*0..]->(baseTagClass:TagClass |
| snb-sf1 | neug | snb-interactive/ic14 | error | RuntimeError: Failed to execute query: MATCH (person1:Person {id: $person1Id})-[path:KNOWS* ALL SHORTEST 1..30]-(person2:Person {id: $person2Id}) WITH list_concat(list_concat([person1.id], properties( |
| snb-sf1 | neug | snb-interactive/ic2 | ok | mismatch vs neo4j-community: b0: row 0: ('Aisso', 10995116287612, 'Barre', '', '2011-08-29T21:52:04.124000', 1236953577180) vs ('Aisso', 10995116287612, 'Barre', 'photo1236953577180.jpg', '2011-08-29T |
| snb-sf1 | neug | snb-interactive/ic3 | error | RuntimeError: Failed to execute query: // Q3. Friends and friends of friends that have been to given countries /* :params {   personId: 6597069766734,   countryXName: "Angola",   countryYName: "Colomb |
| snb-sf1 | neug | snb-interactive/ic5 | error | RuntimeError: Failed to execute query: // Q5. New groups /* :params { personId: 6597069766734, minDate: 1288612800000 } */ MATCH (person:Person { id: $personId })-[:KNOWS*1..2]-(otherPerson) WHERE     |
| snb-sf1 | neug | snb-interactive/ic6 | error | RuntimeError: Failed to execute query: // Q6. Tag co-occurrence /* :params { personId: 4398046511333, tagName: "Carl_Gustaf_Emil_Mannerheim" } */ MATCH (knownTag:Tag { name: $tagName }) WITH knownTag. |
| snb-sf1 | neug | snb-interactive/ic7 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $personId})<-[:HAS_CREATOR]-(message:Post:Comment)<-[like:LIKES]-(liker:Person)     WITH liker, person, max(like.creationDate) AS likeT |
| snb-sf1 | neug | snb-interactive/ic9 | ok | mismatch vs neo4j-community: b0: row 0: ('', '2011-08-29T23:56:20.765000', 1236950744554, 'Eli', 4044, 'Chihab') vs ('About Anthony of Padua, ins de Bulhões; 15 August 1195 – 13 June 1231) was a Portu |
| snb-sf1 | neug | snb-interactive/is2 | ok | mismatch vs neo4j-community: b4: row 0: ('', '2012-11-28T21:45:52.230000', 2336462575463, 'Rafael', 2783, 'Alonso', 2336462575463) vs ('About Alexander Downer, serving in Australian history. HAbout Ov |
| finbench-sf0.1 | neug | finbench/tcr1 | error | RuntimeError: Failed to execute query: MATCH p = (account:Account {id: $id})-[:TRANSFER* TRAIL 1..3 (r, _ \| WHERE $startTime < r.createTime AND r.createTime < $endTime)]->(other:Account) WITH p, othe |
| finbench-sf0.1 | neug | finbench/tcr10 | error | RuntimeError: Failed to execute query: MATCH (p1:Person {id: $pid1}), (p2:Person {id: $pid2}) OPTIONAL MATCH (p1)-[e1:INVEST]->(c1:Company) WHERE $startTime < e1.createTime AND e1.createTime < $endTim |
| finbench-sf0.1 | neug | finbench/tcr11 | error | RuntimeError: Failed to execute query: MATCH p = (p1:Person {id: $id})-[:GUARANTEE* TRAIL 1..30 (r, _ \| WHERE $startTime < r.createTime AND r.createTime < $endTime)]->(other:Person) WITH DISTINCT oth |
| finbench-sf0.1 | neug | finbench/tcr12 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $id})-[:OWN]->(pAcc:Account)-[e2:TRANSFER]->(compAcc:Account)<-[:OWN]-(:Company) WHERE $startTime < e2.createTime AND e2.createTime < $ |
| finbench-sf0.1 | neug | finbench/tcr2 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $id})-[:OWN]->(account:Account) MATCH p = (other:Account)-[:TRANSFER* TRAIL 1..3 (r, _ \| WHERE $startTime < r.createTime AND r.createT |
| finbench-sf0.1 | neug | finbench/tcr4 | error | RuntimeError: Failed to execute query: MATCH (src:Account {id: $id1})-[e1:TRANSFER]->(dst:Account {id: $id2}) WHERE $startTime < e1.createTime AND e1.createTime < $endTime WITH DISTINCT src, dst MATCH |
| finbench-sf0.1 | neug | finbench/tcr5 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $id})-[:OWN]->(src:Account) MATCH p = (src)-[:TRANSFER* TRAIL 1..3 (r, _ \| WHERE $startTime < r.createTime AND r.createTime < $endTime |
| finbench-sf0.1 | neug | finbench/tcr6 | error | RuntimeError: Failed to execute query: MATCH (dstCard:Account {id: $id})<-[e2:WITHDRAW]-(mid:Account) WHERE $startTime < e2.createTime AND e2.createTime < $endTime AND e2.amount > $threshold2 WITH mid |
| finbench-sf0.1 | neug | finbench/tcr7 | error | RuntimeError: Failed to execute query: MATCH (mid:Account {id: $id}) OPTIONAL MATCH (src:Account)-[e1:TRANSFER]->(mid) WHERE $startTime < e1.createTime AND e1.createTime < $endTime AND e1.amount > $th |
| finbench-sf0.1 | neug | finbench/tcr8 | error | RuntimeError: Failed to execute query: MATCH (loan:Loan {id: $id})-[d:DEPOSIT]->(src:Account) WHERE $startTime < d.createTime AND d.createTime < $endTime MATCH p = (src)-[:TRANSFER\|WITHDRAW* TRAIL 1. |
| finbench-sf0.1 | neug | finbench/tcr9 | error | RuntimeError: Failed to execute query: MATCH (mid:Account {id: $id}) OPTIONAL MATCH (mid)<-[e1:DEPOSIT]-(:Loan) WHERE $startTime < e1.createTime AND e1.createTime < $endTime AND e1.amount > $threshold |
| finbench-sf0.1 | neug | finbench/tsr2 | error | RuntimeError: Failed to execute query: MATCH (acc:Account {id: $id}) OPTIONAL MATCH (acc)-[e1:TRANSFER]->(:Account) WHERE $startTime < e1.createTime AND e1.createTime < $endTime WITH acc, count(e1) AS |
| finbench-sf0.1 | neug | finbench/tsr3 | error | RuntimeError: Failed to execute query: MATCH (dst:Account {id: $id}) OPTIONAL MATCH (dst)<-[e2:TRANSFER]-(:Account) WHERE $startTime < e2.createTime AND e2.createTime < $endTime WITH dst, count(e2) AS |
| finbench-sf0.1 | neug | finbench/tsr4 | error | RuntimeError: Failed to execute query: MATCH (src:Account {id: $id})-[e:TRANSFER]->(dst:Account) WHERE $startTime < e.createTime AND e.createTime < $endTime AND e.amount > $threshold RETURN dst.id AS  |
| finbench-sf0.1 | neug | finbench/tsr5 | error | RuntimeError: Failed to execute query: MATCH (dst:Account {id: $id})<-[e:TRANSFER]-(src:Account) WHERE $startTime < e.createTime AND e.createTime < $endTime AND e.amount > $threshold RETURN src.id AS  |
| finbench-sf1 | neug | finbench/tcr1 | error | RuntimeError: Failed to execute query: MATCH p = (account:Account {id: $id})-[:TRANSFER* TRAIL 1..3 (r, _ \| WHERE $startTime < r.createTime AND r.createTime < $endTime)]->(other:Account) WITH p, othe |
| finbench-sf1 | neug | finbench/tcr10 | error | RuntimeError: Failed to execute query: MATCH (p1:Person {id: $pid1}), (p2:Person {id: $pid2}) OPTIONAL MATCH (p1)-[e1:INVEST]->(c1:Company) WHERE $startTime < e1.createTime AND e1.createTime < $endTim |
| finbench-sf1 | neug | finbench/tcr11 | error | RuntimeError: Failed to execute query: MATCH p = (p1:Person {id: $id})-[:GUARANTEE* TRAIL 1..30 (r, _ \| WHERE $startTime < r.createTime AND r.createTime < $endTime)]->(other:Person) WITH DISTINCT oth |
| finbench-sf1 | neug | finbench/tcr12 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $id})-[:OWN]->(pAcc:Account)-[e2:TRANSFER]->(compAcc:Account)<-[:OWN]-(:Company) WHERE $startTime < e2.createTime AND e2.createTime < $ |
| finbench-sf1 | neug | finbench/tcr2 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $id})-[:OWN]->(account:Account) MATCH p = (other:Account)-[:TRANSFER* TRAIL 1..3 (r, _ \| WHERE $startTime < r.createTime AND r.createT |
| finbench-sf1 | neug | finbench/tcr4 | error | RuntimeError: Failed to execute query: MATCH (src:Account {id: $id1})-[e1:TRANSFER]->(dst:Account {id: $id2}) WHERE $startTime < e1.createTime AND e1.createTime < $endTime WITH DISTINCT src, dst MATCH |
| finbench-sf1 | neug | finbench/tcr5 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $id})-[:OWN]->(src:Account) MATCH p = (src)-[:TRANSFER* TRAIL 1..3 (r, _ \| WHERE $startTime < r.createTime AND r.createTime < $endTime |
| finbench-sf1 | neug | finbench/tcr6 | error | RuntimeError: Failed to execute query: MATCH (dstCard:Account {id: $id})<-[e2:WITHDRAW]-(mid:Account) WHERE $startTime < e2.createTime AND e2.createTime < $endTime AND e2.amount > $threshold2 WITH mid |
| finbench-sf1 | neug | finbench/tcr7 | error | RuntimeError: Failed to execute query: MATCH (mid:Account {id: $id}) OPTIONAL MATCH (src:Account)-[e1:TRANSFER]->(mid) WHERE $startTime < e1.createTime AND e1.createTime < $endTime AND e1.amount > $th |
| finbench-sf1 | neug | finbench/tcr8 | error | RuntimeError: Failed to execute query: MATCH (loan:Loan {id: $id})-[d:DEPOSIT]->(src:Account) WHERE $startTime < d.createTime AND d.createTime < $endTime MATCH p = (src)-[:TRANSFER\|WITHDRAW* TRAIL 1. |
| finbench-sf1 | neug | finbench/tcr9 | error | RuntimeError: Failed to execute query: MATCH (mid:Account {id: $id}) OPTIONAL MATCH (mid)<-[e1:DEPOSIT]-(:Loan) WHERE $startTime < e1.createTime AND e1.createTime < $endTime AND e1.amount > $threshold |
| finbench-sf1 | neug | finbench/tsr2 | error | RuntimeError: Failed to execute query: MATCH (acc:Account {id: $id}) OPTIONAL MATCH (acc)-[e1:TRANSFER]->(:Account) WHERE $startTime < e1.createTime AND e1.createTime < $endTime WITH acc, count(e1) AS |
| finbench-sf1 | neug | finbench/tsr3 | error | RuntimeError: Failed to execute query: MATCH (dst:Account {id: $id}) OPTIONAL MATCH (dst)<-[e2:TRANSFER]-(:Account) WHERE $startTime < e2.createTime AND e2.createTime < $endTime WITH dst, count(e2) AS |
| finbench-sf1 | neug | finbench/tsr4 | error | RuntimeError: Failed to execute query: MATCH (src:Account {id: $id})-[e:TRANSFER]->(dst:Account) WHERE $startTime < e.createTime AND e.createTime < $endTime AND e.amount > $threshold RETURN dst.id AS  |
| finbench-sf1 | neug | finbench/tsr5 | error | RuntimeError: Failed to execute query: MATCH (dst:Account {id: $id})<-[e:TRANSFER]-(src:Account) WHERE $startTime < e.createTime AND e.createTime < $endTime AND e.amount > $threshold RETURN src.id AS  |
| snb-sf0.1 | relate | custom/datetime/ts6 | error | RelateNativeError: type error: no such component 'epochMillis' on a localdatetime value |
| snb-sf0.1 | relate-bolt | custom/datetime/ts6 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "type error: no such component 'epochMillis' on a  |
| snb-sf1 | relate | custom/datetime/ts6 | error | RelateNativeError: type error: no such component 'epochMillis' on a localdatetime value |
| snb-sf1 | relate-bolt | custom/datetime/ts6 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.ClientError.Statement.TypeError" }), BoltString  |
| snb-sf0.1 | lance-csr | custom/strings/s1 | error | ValueError: Query planning error: no combination of relationship types and labels in this pattern is consistent with the configured endpoint labels |
| snb-sf1 | lance-csr | custom/strings/s1 | error | ValueError: Query planning error: no combination of relationship types and labels in this pattern is consistent with the configured endpoint labels |
| finbench-sf0.1 | lance-csr | custom/timepaths/tp1 | ok | mismatch vs neo4j-community: b0: row 0: (220622750000.0, 43764) vs (220645695000.0, 43768) |
| finbench-sf0.1 | lance-csr | custom/timepaths/tp2 | ok | mismatch vs neo4j-community: b0: row 0: (303967542000.0, 60909) vs (304043641000.0, 60924) |
| finbench-sf1 | lance-csr | custom/timepaths/tp1 | ok | mismatch vs neo4j-community: b0: row 0: (2183745010000.0, 435980) vs (2183841530000.0, 435997) |
| finbench-sf1 | lance-csr | custom/timepaths/tp2 | ok | mismatch vs neo4j-community: b0: row 0: (2844260730000.0, 570025) vs (2844576730000.0, 570436) |
| finbench-sf1 | lance-csr | custom/timepaths/tp3 | ok | mismatch vs neo4j-community: b0: row 0: (26504, 0.995563423, 83288436600.0) vs (26505, 0.995563423, 83290292000.0) |
| snb-sf1 | relate-bolt | custom/degrees/d3 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.ClientError.Statement.SemanticError" }), BoltStr |
| snb-sf1 | relate-bolt | custom/degrees/d4 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "This statement tried to build a single value of 2 |
| snb-sf1 | relate-bolt | custom/sparse/p5 | timeout |  |
| snb-sf1 | relate-bolt | custom/strings/s3 | timeout |  |
| snb-sf0.1 | ladybug | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 5: (1178, 'I', 1063, 107963) vs (1178, 'I', 1063, 107974) |
| snb-sf1 | ladybug | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 2: (13101, 'K', 1601, 1193132) vs (13101, 'K', 1601, 1193153) |
| snb-sf1 | relate | custom/degrees/d3 | error | RelateNativeError: NestedEvaluationBudgetExceeded: nested evaluation exceeds 1000000 passes per statement; nested subqueries compound per level (security budget). |
| snb-sf1 | relate | custom/degrees/d4 | error | RelateNativeError: This statement tried to build a single value of 256 MB. This is a safety limit protecting against memory exhaustion (not a database limit) — build the value in smaller pieces, or ra |
| snb-sf1 | relate | custom/sparse/p5 | timeout |  |
| snb-sf1 | relate | custom/strings/s3 | timeout |  |
