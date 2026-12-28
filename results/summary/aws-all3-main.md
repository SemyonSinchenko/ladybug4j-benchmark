# Run `aws-all3-main`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (2dc6e05, codegen interpreted)', 'ladybug4j-bolt': '0.1.0 (2dc6e05)', 'ladybug4j-eager': '0.1.0 (2dc6e05, codegen eager)', 'lance-csr': '0.20.0', 'neo4j-community': '2026.11.0', 'relate': '1.7.0', 'relate-bolt': '1.7.0'}
- Git: {'sha': 'dd52bfe5cdcaa81144da8b76f56b2e055c5ff377', 'dirty': True}
- Merged from runs ['aws-ng1', 'aws-all2-main'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| b1 | 46.9 | 8.8 | 5.2 | 5.9 | 93.5 | 93.5 | 20.1 | 22.5 | 20.6 |
| b2 | 215.2 | 117.5 | 35.0 | 22.8 | 493.1 | 492.5 | 57.0 | 59.5 | 57.0 |
| b3 | 102.7 | 18.9 | 6.8 | 10.4 | 227.4 | 227.1 | 10.6 | 11.6 | 10.0 |
| b4 | 183.8 | 12.9 | 26.9 | 11.7 | 563.9 | 566.0 | 65.6 | 44.6 | 44.1 |
| b5 | 16.4 | 16.8 | 9.4 | 12.6 | 121.9 | 137.6 | 8.3 | 7.0 | 7.8 |
| b6 | 45.3 | 1.9 | 5.1 | 16.2 | 12.1 | 13.5 | 2.7 | 2.3 | 2.3 |
| b7 | 210.9 | 22.4 | 18.5 | 18.6 | 962.7 | 948.1 | 16.4 | 15.1 | 15.0 |
| b8 | 529.5 | 25.1 | 29.2 | 12.7 | 1.51s | 1.50s | 18.2 | 17.3 | 17.2 |
| b9 | 364.5 | 28.3 | 27.0 | 16.6 | 511.3 | 523.6 | 21.4 | 21.2 | 20.1 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 7.07× (9) | 8.56× (9) | 9.14× (9) | 0.46× (9) | 0.45× (9) | 7.18× (9) | 7.67× (9) | 7.92× (9) |

## snb-sf0.1 — custom/cycles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| c1 | 109.8 | 619.9 | 25.9 | 654.1 | 62.6 | 62.3 | 255.2 | 224.8 | 245.0 |
| c2 | 482.7 | 249.1 | 79.9 | 732.2 | 11.0 | 11.5 | 18.8 | 20.3 | 19.6 |
| c3 | 280.4 | 64.9 | 117.1 | 69.9 | 3.7 | 4.1 | 16.7 | 16.1 | 15.8 |
| c4 | 128.8 | 41.8 | 38.2 | 634.3 | 57.4 | 58.6 | 50.7 | 52.9 | 51.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 1.46× (4) | 3.79× (4) | 0.55× (4) | 10.74× (4) | 10.28× (4) | 4.66× (4) | 4.71× (4) | 4.72× (4) |

## snb-sf0.1 — custom/degrees

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| d1 | 7.0 | 6.5 | 3.6 | 12.3 | 33.2 | 32.7 | 6.3 | 6.9 | 6.5 |
| d2 | 52.9 | 10.9 | 9.1 | 5.7 | 18.0 | 24.5 | 8.0 | 10.3 | 8.7 |
| d3 | 177.7 | 68.5 | 12.2 | 32.2 | 2.31s | 2.29s | 87.1 | 95.1 | 93.9 |
| d4 | 166.4 | 331.5 | 36.2 | 226.2 | 139.4 | 141.8 | 36.5 | 39.5 | 39.2 |
| d5 | 99.8 | 20.1 | 4.8 | 54.9 | 436.7 | 418.4 | 12.0 | 11.1 | 11.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 2.02× (5) | 6.89× (5) | 2.08× (5) | 0.42× (5) | 0.40× (5) | 3.55× (5) | 3.25× (5) | 3.39× (5) |

## snb-sf0.1 — custom/extend

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| e1 | 1.4 | 1.8 | 3.1 | 4.1 | 0.3 | 0.5 | 2.8 | 2.9 | 3.1 |
| e2 | 2.2 | 1.7 | 4.6 | 3.1 | 0.6 | 0.9 | 2.7 | 2.1 | 2.1 |
| e3 | 2.9 | 2.8 | 6.7 | 5.1 | 5.2 | 5.4 | 2.2 | 2.5 | 2.7 |
| e4 | 1.0 | 1.6 | 14.3 | 2.5 | 0.2 | 0.4 | 1.7 | 1.7 | 2.4 |
| e5 | 6.5 | 8.2 | 6.0 | 6.2 | 1.9 | 2.2 | 12.4 | 13.0 | 13.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.87× (5) | 0.37× (5) | 0.57× (5) | 2.87× (5) | 1.95× (5) | 0.69× (5) | 0.70× (5) | 0.63× (5) |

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

## snb-sf0.1 — custom/fanout

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| f1 | 109.9 | 23.0 | 15.3 | 17.7 | 25.3 | 25.6 | 9.7 | 8.6 | 8.5 |
| f2 | 86.0 | 12.4 | 9.8 | 14.8 | 8.2 | 8.8 | 3.0 | 2.3 | 2.3 |
| f3 | 51.8 | 8.4 | 17.4 | 10.2 | 15.4 | 16.1 | 12.8 | 11.9 | 12.0 |
| f4 | 10.9 | 5.9 | 10.3 | 5.1 | 4.2 | 4.4 | 2.5 | 2.4 | 2.7 |
| f5 | 9.7 | 3.0 | 5.7 | 3.3 | 3.5 | 3.9 | 3.5 | 3.7 | 3.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 4.13× (5) | 3.21× (5) | 4.09× (5) | 4.06× (5) | 3.82× (5) | 6.89× (5) | 7.59× (5) | 7.27× (5) |

## snb-sf0.1 — custom/frontier

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| fr1 | 1.1 | 1.7 | 5.0 | 2.8 | 0.2 | 0.4 | 1.3 | 1.2 | 1.3 |
| fr10 | 2.7 | 2.2 | 5.3 | 3.1 | 0.8 | 1.1 | 1.4 | 1.5 | 1.6 |
| fr100 | 20.2 | 6.4 | 6.3 | 7.0 | 7.4 | 7.5 | 3.1 | 3.0 | 3.1 |
| fr1000 | 114.3 | 44.6 | 14.2 | 43.5 | 67.1 | 108.5 | 9.4 | 8.8 | 49.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 1.60× (4) | 1.30× (4) | 1.27× (4) | 3.12× (4) | 2.16× (4) | 3.40× (4) | 3.52× (4) | 2.16× (4) |

## snb-sf0.1 — custom/histogram

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| h1 | 27.1 | 24.9 | 4.3 | 9.2 | 60.7 | 67.0 | 3.0 | 3.1 | 3.3 |
| h2 | 186.2 | 88.3 | 8.7 | 24.7 | 13.9 | 14.2 | 7.9 | 5.7 | 5.8 |
| h3 | 201.3 | 15.1 | 10.1 | 15.8 | 19.3 | 19.8 | 3.4 | 3.2 | 3.4 |
| h4 | 282.9 | 11.0 | 10.7 | 14.7 | 2.14s | 2.16s | 2.7 | 2.4 | 2.4 |
| h5 | 37.6 | 13.7 | 7.0 | 9.7 | 11.4 | 11.9 | 3.4 | 3.0 | 3.2 |
| h6 | 48.7 | 8.7 | 6.6 | 6.3 | 8.6 | 9.4 | 3.3 | 4.9 | 3.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 4.79× (6) | 11.92× (6) | 7.41× (6) | 2.32× (6) | 2.21× (6) | 24.46× (6) | 25.35× (6) | 25.74× (6) |

## snb-sf0.1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| m1 | 110.3 | 2.9 | 5.1 | 6.1 | 404.3 | 402.5 | 2.8 | 1.8 | 2.6 |
| m2 | 185.8 | 25.9 | 15.5 | 12.1 | 682.3 | 706.2 | 17.3 | 16.7 | 17.3 |
| m3 | 151.2 | 18.1 | 23.1 | error | 449.9 | 458.0 | 9.8 | 9.2 | 11.1 |
| m4 | 114.8 | 15.2 | 18.9 | 10.0 | 419.3 | 410.2 | 20.9 | 15.9 | 18.8 |
| m7 | 85.8 | 14.1 | 9.9 | 2.5 | 120.1 | 150.3 | 5.0 | 4.1 | 4.2 |
| m8 | 115.9 | 15.6 | 12.5 | 3.8 | 426.9 | 436.0 | 32.7 | 4.0 | 5.3 |
| m9 | 202.0 | 20.0 | 30.0 | 6.0 | 687.7 | 697.7 | 8.0 | 5.9 | 6.2 |
| m10 | n/i | 21.2 | 14.7 | n/i | n/i | n/i | 7.9 | 7.3 | 9.3 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 9.68× (7) | 9.18× (7) | 21.99× (6) | 0.33× (7) | 0.31× (7) | 12.72× (7) | 20.76× (7) | 17.77× (7) |

## snb-sf0.1 — custom/sparse

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| p1 | 100.1 | 5.7 | 7.9 | 8.9 | 21.4 | 20.6 | 3.5 | 3.5 | 3.6 |
| p2 | 65.1 | 2.5 | 6.3 | 5.8 | 17.1 | 16.6 | 1.7 | 1.7 | 1.7 |
| p3 | 60.4 | 2.0 | 5.6 | 5.3 | 16.2 | 15.9 | 1.1 | 1.1 | 1.0 |
| p4 | 58.9 | 1.9 | 5.1 | 5.1 | 16.2 | 15.8 | 0.9 | 0.8 | 0.8 |
| p5 | 787.2 | 11.8 | 7.9 | 18.3 | 8.76s | 8.77s | 2.3 | 2.2 | 2.4 |
| p6 | 754.8 | 4.3 | 6.5 | 13.7 | 7.11s | 7.12s | 1.1 | 1.0 | 1.0 |
| p7 | 752.6 | 2.5 | 6.1 | 12.9 | 6.90s | 6.98s | 0.9 | 0.8 | 0.9 |
| p8 | 748.3 | 2.2 | 5.9 | 13.0 | 6.86s | 6.92s | 0.8 | 0.8 | 0.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 69.23× (8) | 36.28× (8) | 24.51× (8) | 0.64× (8) | 0.64× (8) | 172.12× (8) | 178.09× (8) | 175.80× (8) |

## snb-sf0.1 — custom/strings

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| s1 | 251.8 | 12.3 | 20.3 | error | 109.3 | 119.3 | 6.0 | 6.7 | 6.1 |
| s2 | 270.7 | 14.5 | 25.7 | error | 18.0 | 19.2 | 9.1 | 8.0 | 8.8 |
| s3 | 138.3 | 38.6 | 20.8 | 251.4 | 13.65s | 13.61s | 41.5 | 44.8 | 46.4 |
| s4 | 11.0 | 3.7 | 8.0 | 8.3 | 9.0 | 10.3 | 9.9 | 11.3 | 15.9 |
| s5 | 45.8 | ~~10.8~~ ✗ | 8.1 | 9.6 | 116.8 | 120.5 | ~~4.9~~ ✗ | ~~4.8~~ ✗ | ~~4.8~~ ✗ |
| s6 | 6.8 | 3.8 | 3.7 | error | 69.2 | 68.9 | 6.6 | 3.9 | 11.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 5.93× (5) | 4.82× (6) | 1.52× (3) | 0.50× (6) | 0.48× (6) | 5.45× (5) | 5.84× (5) | 4.37× (5) |

## snb-sf0.1 — custom/triangles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| t1 | 445.8 | 29.6 | 14.1 | 32.0 | 2.6 | 3.2 | 11.9 | 11.8 | 12.1 |
| t2 | 809.9 | 72.2 | 16.2 | 80.9 | 5.0 | 5.6 | 12.3 | 13.4 | 12.5 |
| t3 | 101.1 | 133.5 | 17.4 | 32.7 | 5.1 | 6.6 | 19.9 | 19.0 | 23.3 |
| t4 | 451.3 | 8.9 | 38.9 | 23.0 | 1.8 | 2.4 | 4.7 | 4.6 | 4.6 |
| t5 | 1.17s | 51.5 | 36.4 | 9.3 | 78.4 | 80.8 | 23.4 | 22.8 | 25.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 10.80× (5) | 20.24× (5) | 16.02× (5) | 72.79× (5) | 60.88× (5) | 35.89× (5) | 36.02× (5) | 34.06× (5) |

## snb-sf0.1 — snb-interactive

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| ic1 | 2.6 | 13.2 | 15.2 | 53.8 | 2.1 | 2.1 | 16.0 | 16.2 | 11.3 |
| ic2 | 35.2 | 7.6 | 10.5 | 20.9 | 71.8 | 72.3 | 11.9 | 11.1 | 11.2 |
| ic3 | 155.2 | 51.8 | 21.3 | 89.0 | 456.8 | 455.4 | 399.6 | 400.5 | 434.8 |
| ic4 | 34.8 | 9.6 | 9.2 | 40.4 | 73.2 | 78.9 | 34.7 | 36.1 | 35.3 |
| ic5 | 416.2 | 88.7 | 20.0 | 58.7 | 661.8 | 653.2 | 1.49s | 1.53s | 1.47s |
| ic6 | 105.0 | 21.4 | 7.4 | 17.5 | 497.5 | 483.7 | 364.1 | 356.2 | 351.3 |
| ic7 | 7.0 | 36.5 | 13.0 | 35.6 | 8.5 | 8.9 | 1.40s | 1.81s | 1.83s |
| ic8 | 2.0 | 2.8 | 8.4 | 8.1 | 2.9 | 3.2 | 3.7 | 3.6 | 3.7 |
| ic9 | 139.6 | 51.4 | 21.0 | 28.4 | 357.1 | 354.4 | 56.7 | 55.2 | 54.9 |
| is1 | 0.5 | 0.7 | 1.3 | 2.4 | 0.1 | 0.3 | 0.5 | 0.5 | 0.6 |
| is2 | 1.3 | 12.8 | 15.1 | 20.0 | 1.6 | 1.9 | 626.6 | 625.4 | 630.6 |
| is3 | 2.5 | 1.1 | 2.0 | 2.4 | 1.0 | 2.9 | 1.1 | 1.1 | 1.5 |
| is4 | 0.4 | 12.2 | 1.8 | 3.3 | 0.0 | 0.2 | 0.3 | 0.3 | 0.4 |
| is5 | 0.4 | 1.5 | 1.3 | 3.3 | 0.1 | 0.3 | 0.4 | 0.5 | 0.6 |
| is6 | 0.4 | 9.9 | 7.7 | 5.7 | 0.1 | 0.3 | 1.6 | 1.5 | 1.4 |
| is7 | 0.6 | 3.5 | 8.7 | 6.8 | 1.1 | 1.5 | 1.8 | 1.8 | 1.8 |
| ic10 | 32.7 | 37.4 | 13.0 | 49.2 | 181.4 | 179.6 | 60.7 | 57.0 | 63.5 |
| ic11 | 5.2 | 4.2 | 5.3 | 15.9 | 18.0 | 18.4 | 3.3 | 3.1 | 3.0 |
| ic12 | 141.9 | 39.2 | 18.3 | 1.91s | 290.8 | 292.3 | 256.2 | 257.1 | 1.03s |
| ic13 | 0.6 | 0.9 | 11.6 | 2.3 | 0.1 | 0.3 | 0.9 | 0.9 | 0.8 |
| ic14 | 51.3 | 14.5 | 197.0 | 124.8 | 115.7 | 112.4 | 135.8 | 134.8 | 131.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (21) | 0.80× (21) | 0.81× (21) | 0.39× (21) | 1.03× (21) | 0.64× (21) | 0.41× (21) | 0.40× (21) | 0.37× (21) |

## snb-sf1 — custom/boolean

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| b1 | 527.3 | 17.4 | 13.9 | 17.3 | 1.19s | 1.15s | 37.2 | 38.2 | 36.2 |
| b2 | 3.55s | 437.3 | 82.4 | 140.4 | 8.49s | 8.47s | 489.5 | 478.7 | 487.4 |
| b3 | 1.76s | 46.5 | 19.7 | 24.0 | 2.90s | 2.87s | 53.5 | 58.5 | 52.6 |
| b4 | 1.24s | 43.3 | 51.9 | 45.9 | 4.34s | 4.39s | 279.6 | 253.9 | 258.8 |
| b5 | 109.4 | 74.0 | 16.6 | 53.4 | 2.30s | 2.37s | 40.1 | 39.7 | 42.7 |
| b6 | 418.8 | 46.6 | 18.6 | 106.0 | 46.4 | 62.9 | 8.7 | 9.5 | 7.9 |
| b7 | 2.50s | 171.2 | 26.7 | 80.6 | 11.43s | 11.00s | 107.0 | 107.7 | 110.5 |
| b8 | 5.49s | 173.9 | 31.7 | 30.7 | 17.39s | 16.95s | 130.7 | 124.3 | 126.9 |
| b9 | 3.97s | 192.9 | 31.7 | 37.6 | 3.84s | 4.03s | 158.5 | 160.2 | 162.1 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 14.78× (9) | 46.67× (9) | 26.85× (9) | 0.46× (9) | 0.45× (9) | 15.40× (9) | 15.32× (9) | 15.62× (9) |

## snb-sf1 — custom/cycles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| c1 | 508.5 | 1.53s | 296.7 | 7.05s | 320.4 | 321.2 | 1.45s | 1.41s | 1.52s |
| c2 | 3.02s | 399.9 | 1.18s | 7.48s | 30.7 | 32.5 | 38.1 | 39.3 | 37.9 |
| c3 | 1.56s | 117.5 | 38.82s | 398.3 | 9.8 | 11.0 | 28.0 | 29.2 | 28.3 |
| c4 | 797.9 | 211.8 | 426.8 | 3.72s | 52.0 | 54.5 | 1.08s | 1.08s | 1.16s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 3.34× (4) | 0.76× (4) | 0.40× (4) | 24.86× (4) | 23.52× (4) | 5.81× (4) | 5.74× (4) | 5.64× (4) |

## snb-sf1 — custom/degrees

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| d1 | 63.4 | 10.8 | 6.6 | 39.5 | 350.0 | 345.3 | 18.8 | 15.7 | 16.0 |
| d2 | 950.9 | 54.6 | 20.8 | 15.3 | 212.5 | 268.5 | 32.1 | 35.0 | 35.3 |
| d3 | 1.85s | 481.9 | 27.0 | 182.5 | error | error | 446.0 | 510.6 | 536.2 |
| d4 | 8.69s | 4.17s | 772.3 | 4.71s | error | error | 1.38s | 1.37s | 1.40s |
| d5 | 1.37s | 42.6 | 7.0 | 212.2 | 5.47s | 5.41s | 44.1 | 46.1 | 42.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 7.66× (5) | 36.68× (5) | 6.55× (5) | 0.59× (3) | 0.55× (3) | 9.58× (5) | 9.43× (5) | 9.39× (5) |

## snb-sf1 — custom/extend

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| e1 | 1.4 | 1.9 | 4.7 | 4.9 | 0.3 | 0.6 | 1.5 | 1.4 | 1.8 |
| e2 | 4.1 | 2.1 | 5.6 | 4.1 | 1.8 | 2.0 | 2.3 | 2.8 | 2.7 |
| e3 | 7.0 | 4.6 | 9.3 | 6.1 | 20.2 | 20.2 | 5.8 | 6.3 | 6.7 |
| e4 | 0.9 | 1.7 | 15.3 | 5.1 | 0.2 | 0.4 | 2.2 | 2.2 | 3.4 |
| e5 | 35.2 | 50.8 | 10.1 | 11.1 | 16.4 | 17.2 | 49.5 | 50.2 | 52.1 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.96× (5) | 0.51× (5) | 0.71× (5) | 2.06× (5) | 1.54× (5) | 0.90× (5) | 0.86× (5) | 0.74× (5) |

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

## snb-sf1 — custom/fanout

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| f1 | 1.12s | 205.3 | 36.9 | 108.1 | 190.4 | 198.2 | 59.4 | 65.4 | 59.3 |
| f2 | 2.29s | 42.7 | 126.2 | 246.0 | 160.9 | 168.3 | 35.9 | 20.9 | 18.9 |
| f3 | 763.8 | 58.5 | 117.4 | 97.7 | 248.9 | 255.3 | 95.0 | 78.5 | 79.6 |
| f4 | 132.4 | 19.9 | 72.8 | 33.1 | 140.1 | 142.2 | 13.6 | 13.8 | 14.0 |
| f5 | 52.7 | 10.2 | 18.2 | 7.4 | 21.2 | 22.6 | 14.2 | 14.3 | 14.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 10.56× (5) | 7.17× (5) | 7.36× (5) | 3.60× (5) | 3.47× (5) | 12.86× (5) | 14.53× (5) | 15.01× (5) |

## snb-sf1 — custom/frontier

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| fr1 | 1.9 | 1.6 | 5.7 | 3.0 | 0.5 | 0.7 | 2.3 | 2.6 | 1.4 |
| fr10 | 10.2 | 2.4 | 7.3 | 4.3 | 4.3 | 4.5 | 2.9 | 3.2 | 3.0 |
| fr100 | 92.0 | 6.4 | 11.6 | 16.3 | 40.1 | 38.8 | 9.1 | 8.9 | 8.9 |
| fr1000 | 931.3 | 39.1 | 33.4 | 131.6 | 372.0 | 406.1 | 25.8 | 23.9 | 65.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 6.43× (4) | 3.20× (4) | 2.79× (4) | 2.64× (4) | 2.38× (4) | 5.73× (4) | 5.59× (4) | 5.10× (4) |

## snb-sf1 — custom/histogram

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| h1 | 919.3 | 115.3 | 7.6 | 21.2 | 1.56s | 1.58s | 34.3 | 34.2 | 35.1 |
| h2 | 4.97s | 748.4 | 73.8 | 414.2 | 357.9 | 367.0 | 110.0 | 52.6 | 57.6 |
| h3 | 5.18s | 43.8 | 140.6 | 262.1 | 450.8 | 467.6 | 32.9 | 20.3 | 22.2 |
| h4 | 7.81s | 26.8 | 162.4 | 231.0 | 66.13s | 65.51s | 31.0 | 18.1 | 19.7 |
| h5 | 727.3 | 45.9 | 59.8 | 18.1 | 238.2 | 253.5 | 12.0 | 12.6 | 13.2 |
| h6 | 535.8 | 25.9 | 23.9 | 27.2 | 46.0 | 45.9 | 17.4 | 18.0 | 16.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 29.05× (6) | 39.69× (6) | 25.50× (6) | 2.71× (6) | 2.65× (6) | 66.89× (6) | 88.58× (6) | 84.62× (6) |

## snb-sf1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| m1 | 1.15s | 6.7 | 11.6 | 22.8 | 4.42s | 4.51s | 12.7 | 7.6 | 8.4 |
| m2 | 1.78s | 220.7 | 30.8 | 26.2 | 7.96s | 7.47s | 115.8 | 113.6 | 132.5 |
| m3 | 1.66s | 132.6 | 29.5 | error | 7.34s | 7.35s | 67.9 | 59.3 | 56.9 |
| m4 | 1.39s | 158.4 | 40.1 | 77.7 | 5.27s | 5.29s | 189.4 | 118.1 | 117.0 |
| m7 | 953.6 | 128.2 | 22.0 | 11.0 | 3.54s | 3.51s | 38.7 | 28.2 | 28.8 |
| m8 | 1.24s | 129.3 | 24.7 | 13.2 | 6.16s | 6.15s | 363.4 | 34.3 | 34.5 |
| m9 | 2.15s | 145.0 | 35.5 | 16.1 | 9.30s | 9.15s | 50.8 | 35.4 | 36.1 |
| m10 | n/i | 187.3 | 21.9 | n/i | n/i | n/i | 40.8 | 45.1 | 48.3 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 14.88× (7) | 54.75× (7) | 63.69× (6) | 0.24× (7) | 0.24× (7) | 18.99× (7) | 34.47× (7) | 33.30× (7) |

## snb-sf1 — custom/sparse

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| p1 | 2.08s | 80.7 | 22.6 | 55.4 | 97.0 | 96.8 | 16.7 | 16.7 | 17.2 |
| p2 | 1.05s | 25.0 | 10.5 | 16.7 | 94.4 | 91.7 | 6.6 | 6.2 | 6.4 |
| p3 | 937.7 | 16.8 | 9.4 | 13.1 | 89.1 | 86.8 | 4.7 | 4.4 | 4.5 |
| p4 | 926.6 | 15.0 | 9.2 | 12.0 | 84.7 | 81.0 | 4.2 | 3.9 | 4.0 |
| p5 | 18.38s | 48.4 | 20.8 | 396.8 | timeout | timeout | 21.2 | 20.0 | 20.4 |
| p6 | 17.40s | 15.6 | 10.9 | 206.8 | 251.05s | 253.88s | 5.4 | 4.9 | 4.7 |
| p7 | 17.32s | 5.8 | 9.8 | 186.8 | 243.11s | 245.16s | 2.3 | 2.0 | 2.2 |
| p8 | 17.34s | 4.4 | 9.5 | 180.3 | 240.98s | 244.34s | 2.0 | 1.8 | 1.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 256.15× (8) | 378.37× (8) | 67.89× (8) | 1.38×* (7) | 1.40×* (7) | 797.14× (8) | 855.35× (8) | 837.09× (8) |

\* Counting timeouts as the time limit: relate 0.94× (8); relate-bolt 0.95× (8).

## snb-sf1 — custom/strings

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| s1 | 3.00s | 52.5 | 43.0 | error | 2.12s | 2.24s | 29.6 | 30.7 | 30.0 |
| s2 | 3.20s | 55.0 | 27.9 | error | 237.0 | 258.3 | 62.7 | 64.0 | 64.8 |
| s3 | 3.94s | 374.8 | 38.5 | 2.08s | timeout | timeout | 1.36s | 1.50s | 1.51s |
| s4 | 40.2 | 3.9 | 11.7 | 10.6 | 6.72s | 6.78s | 10.6 | 11.9 | 17.2 |
| s5 | 463.1 | ~~42.8~~ ✗ | 9.0 | 71.8 | 1.27s | 1.32s | ~~30.4~~ ✗ | ~~28.8~~ ✗ | ~~27.7~~ ✗ |
| s6 | 82.8 | 9.1 | 8.0 | error | 878.2 | 852.0 | 13.3 | 15.1 | 15.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 20.11× (5) | 33.87× (6) | 3.59× (3) | 0.33×* (5) | 0.32×* (5) | 12.88× (5) | 11.90× (5) | 11.08× (5) |

\* Counting timeouts as the time limit: relate 0.19× (6); relate-bolt 0.19× (6).

## snb-sf1 — custom/triangles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| t1 | 15.34s | 537.8 | 311.1 | 557.1 | 34.9 | 40.1 | 107.6 | 107.4 | 114.0 |
| t2 | 30.68s | 802.5 | 229.9 | 2.04s | 72.1 | 81.1 | 102.5 | 107.0 | 114.7 |
| t3 | 2.18s | 822.0 | 48.0 | 591.1 | 109.4 | 125.5 | 370.0 | 381.5 | 384.1 |
| t4 | 9.23s | 21.5 | 1.26s | 127.0 | 31.7 | 38.0 | 20.0 | 18.8 | 19.9 |
| t5 | 8.94s | 522.7 | 120.7 | 76.5 | 246.6 | 298.7 | 249.6 | 253.9 | 254.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 29.22× (5) | 43.83× (5) | 26.48× (5) | 131.57× (5) | 112.87× (5) | 83.91× (5) | 83.49× (5) | 80.28× (5) |

## snb-sf1 — snb-interactive

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| ic1 | 15.3 | 25.3 | 20.1 | 63.2 | 13.4 | 13.7 | 25.7 | 23.2 | 24.7 |
| ic2 | 151.9 | 27.0 | 19.9 | 186.0 | 410.7 | 433.1 | 31.9 | 32.1 | 32.2 |
| ic3 | 1.45s | 327.6 | 43.2 | 245.8 | 4.95s | 5.08s | 9.29s | 9.54s | 9.86s |
| ic4 | 179.1 | 31.8 | 15.7 | 160.1 | 490.1 | 510.9 | 32.3 | 31.8 | 30.9 |
| ic5 | 10.38s | 682.3 | 45.9 | 233.4 | 8.28s | 8.60s | 14.22s | 14.28s | 13.04s |
| ic6 | 1.07s | 80.8 | 11.5 | 90.8 | 4.67s | 4.72s | 3.96s | 3.88s | 3.79s |
| ic7 | 41.2 | 270.0 | 21.6 | 86.0 | 44.8 | 47.0 | 30.10s | 30.54s | 29.46s |
| ic8 | 6.1 | 7.0 | 12.0 | 14.8 | 18.1 | 19.8 | 9.8 | 9.9 | 10.0 |
| ic9 | 1.32s | 306.9 | 34.8 | 266.2 | 3.83s | 3.92s | 365.0 | 355.8 | 351.7 |
| is1 | 0.5 | 0.7 | 1.4 | 2.5 | 0.1 | 0.3 | 0.6 | 0.6 | 0.6 |
| is2 | 3.0 | 7.8 | 28.3 | 48.3 | 6.0 | 6.7 | 6.36s | 6.38s | 6.63s |
| is3 | 11.1 | 2.9 | 2.3 | 2.8 | 2.7 | 7.4 | 3.3 | 3.1 | 3.2 |
| is4 | 0.4 | 42.0 | 1.9 | 9.5 | 0.0 | 0.2 | 0.3 | 0.4 | 0.4 |
| is5 | 0.4 | 4.2 | 1.3 | 7.7 | 0.1 | 0.3 | 0.5 | 0.6 | 0.5 |
| is6 | 0.4 | 79.7 | 15.7 | 11.0 | 0.1 | 0.3 | 3.3 | 3.1 | 3.5 |
| is7 | 0.6 | 5.3 | 11.8 | 11.3 | 2.9 | 3.1 | 2.1 | 2.2 | 1.8 |
| ic10 | 326.7 | 159.5 | 17.6 | 97.3 | 4.21s | 4.24s | 150.9 | 152.4 | 153.3 |
| ic11 | 30.8 | 9.7 | 6.6 | 42.8 | 108.6 | 109.6 | 7.3 | 7.6 | 7.4 |
| ic12 | 1.02s | 116.3 | 40.0 | 9.83s | 1.30s | 1.31s | 1.32s | 1.28s | 4.63s |
| ic13 | 0.6 | 1.4 | 35.1 | 2.5 | 0.2 | 0.4 | 0.8 | 0.8 | 0.7 |
| ic14 | 847.3 | 71.7 | 5.88s | 263.3 | 2.29s | 2.34s | 3.90s | 4.01s | 4.01s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (21) | 1.03× (21) | 1.78× (21) | 0.61× (21) | 0.90× (21) | 0.58× (21) | 0.46× (21) | 0.46× (21) | 0.44× (21) |

## finbench-sf0.1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| m5 | 68.2 | 14.2 | 6.9 | 6.1 | 178.8 | 176.6 | 47.8 | 51.6 | 41.8 |
| m6 | n/i | 9.7 | 6.2 | n/i | n/i | n/i | 32.8 | 32.2 | 31.3 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 4.81× (1) | 9.81× (1) | 11.12× (1) | 0.38× (1) | 0.39× (1) | 1.43× (1) | 1.32× (1) | 1.63× (1) |

## finbench-sf0.1 — custom/timepaths

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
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

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| tcr1 | 2.0 | 5.3 | 3.7 | 28.8 | 0.4 | 0.6 | 8.6 | 19.8 | 18.1 |
| tcr2 | 1.0 | 7.3 | 4.6 | 35.3 | 455.1 | 476.2 | 2.8 | 2.8 | 2.6 |
| tcr3 | 1.1 | 2.0 | 3.2 | error | 0.0 | 0.3 | 0.8 | 1.3 | 1.2 |
| tcr4 | 0.9 | 4.2 | 3.1 | 20.2 | 0.1 | 0.3 | 2.1 | 2.1 | 2.6 |
| tcr5 | 0.8 | 5.3 | 3.8 | 41.6 | 1.1 | 1.3 | 4.3 | 4.4 | 2.8 |
| tcr6 | 1.1 | 1.7 | 2.7 | 7.2 | 0.2 | 0.4 | 12.8 | 3.4 | 3.3 |
| tcr7 | 0.9 | 2.4 | 2.6 | 14.2 | 0.1 | 0.3 | 1.4 | 1.0 | 0.9 |
| tcr8 | 0.8 | 8.3 | 5.0 | 26.3 | 0.5 | 0.7 | 6.1 | 4.9 | 4.9 |
| tcr9 | 0.9 | 5.1 | 3.3 | 33.3 | 0.2 | 0.4 | 2.0 | 1.3 | 1.1 |
| tsr1 | 0.7 | 0.7 | 0.6 | 1.4 | 0.0 | 0.2 | 1.6 | 1.6 | 2.3 |
| tsr2 | 2.9 | 2.6 | 2.5 | 15.6 | 0.5 | 0.7 | 1.1 | 1.1 | 0.7 |
| tsr3 | 0.9 | 2.9 | 2.1 | 14.9 | 0.5 | 0.7 | 1.2 | 1.2 | 0.8 |
| tsr4 | 2.9 | 1.0 | 1.3 | 4.5 | 0.4 | 0.7 | 0.6 | 1.0 | 0.6 |
| tsr5 | 0.8 | 1.0 | 1.4 | 4.4 | 0.4 | 0.7 | 0.6 | 0.9 | 0.6 |
| tsr6 | 0.7 | 0.9 | 2.9 | 4.5 | 0.4 | 0.6 | 0.6 | 0.7 | 0.6 |
| tcr10 | 2.0 | 4.3 | 3.3 | 38.9 | 0.2 | 0.4 | 2.0 | 3.8 | 3.3 |
| tcr11 | 1.3 | 3.7 | 2.7 | 8.0 | 0.2 | 0.4 | 6.7 | 5.9 | 6.8 |
| tcr12 | 1.1 | 1.1 | 3.7 | 3.9 | 0.1 | 0.3 | 1.2 | 1.0 | 1.1 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (18) | 0.44× (18) | 0.43× (18) | 0.09× (17) | 3.52× (18) | 1.65× (18) | 0.56× (18) | 0.55× (18) | 0.62× (18) |

## finbench-sf1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| m5 | 614.9 | 33.1 | 35.5 | 12.5 | 1.96s | 1.98s | 70.2 | 55.2 | 56.5 |
| m6 | n/i | 23.4 | 33.4 | n/i | n/i | n/i | 46.4 | 43.1 | 40.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 18.57× (1) | 17.33× (1) | 49.09× (1) | 0.31× (1) | 0.31× (1) | 8.75× (1) | 11.14× (1) | 10.88× (1) |

## finbench-sf1 — custom/timepaths

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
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

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| tcr1 | 1.9 | 6.3 | 4.1 | 31.6 | 0.6 | 0.8 | 5.6 | 6.4 | 8.3 |
| tcr2 | 1.2 | 8.1 | 5.3 | 38.8 | 6.35s | 6.56s | 2.9 | 3.4 | 3.4 |
| tcr3 | 1.1 | 2.0 | 4.2 | error | 0.0 | 0.3 | 0.9 | 1.2 | 0.9 |
| tcr4 | 0.8 | 5.8 | 3.8 | 19.1 | 0.1 | 0.3 | 4.5 | 4.5 | 4.3 |
| tcr5 | 1.0 | 6.9 | 4.7 | 47.0 | 2.0 | 2.2 | 5.9 | 6.1 | 7.3 |
| tcr6 | 0.8 | 1.8 | 2.7 | 7.4 | 0.2 | 0.4 | 2.3 | 2.1 | 2.3 |
| tcr7 | 0.9 | 2.4 | 3.1 | 14.9 | 0.1 | 0.4 | 0.9 | 0.9 | 1.2 |
| tcr8 | 0.7 | 8.4 | 6.1 | 40.0 | 0.5 | 0.8 | 8.2 | 8.2 | 8.9 |
| tcr9 | 0.8 | 5.0 | 3.7 | 33.3 | 0.2 | 0.4 | 1.2 | 1.3 | 1.7 |
| tsr1 | 0.7 | 0.7 | 0.7 | 1.7 | 0.0 | 0.2 | 1.4 | 1.3 | 1.3 |
| tsr2 | 2.2 | 2.6 | 3.0 | 16.8 | 0.7 | 1.0 | 1.1 | 1.1 | 1.0 |
| tsr3 | 1.3 | 3.0 | 2.6 | 17.1 | 1.1 | 1.3 | 1.3 | 1.4 | 1.3 |
| tsr4 | 4.9 | 1.2 | 1.5 | 4.4 | 0.6 | 0.9 | 0.7 | 0.7 | 0.8 |
| tsr5 | 1.1 | 1.2 | 1.9 | 5.2 | 0.8 | 1.1 | 0.7 | 0.6 | 0.8 |
| tsr6 | 1.1 | 1.4 | 3.7 | 5.3 | 1.4 | 1.6 | 1.0 | 0.9 | 1.1 |
| tcr10 | 1.9 | 4.6 | 3.5 | 39.8 | 0.2 | 0.4 | 2.4 | 2.5 | 2.7 |
| tcr11 | 1.4 | 3.2 | 2.8 | 9.5 | 0.2 | 0.4 | 2.2 | 2.1 | 2.0 |
| tcr12 | 1.1 | 1.1 | 4.2 | 4.1 | 0.1 | 0.3 | 1.2 | 1.2 | 1.1 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (18) | 0.43× (18) | 0.39× (18) | 0.09× (17) | 2.51× (18) | 1.23× (18) | 0.66× (18) | 0.65× (18) | 0.60× (18) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | ladybug4j | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 5: (1178, 'I', 1063, 107963) vs (1178, 'I', 1063, 107974) |
| snb-sf0.1 | ladybug4j-eager | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 5: (1178, 'I', 1063, 107963) vs (1178, 'I', 1063, 107974) |
| snb-sf0.1 | ladybug4j-bolt | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 5: (1178, 'I', 1063, 107963) vs (1178, 'I', 1063, 107974) |
| snb-sf1 | ladybug4j | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 2: (13101, 'K', 1601, 1193132) vs (13101, 'K', 1601, 1193153) |
| snb-sf1 | ladybug4j-eager | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 2: (13101, 'K', 1601, 1193132) vs (13101, 'K', 1601, 1193153) |
| snb-sf1 | ladybug4j-bolt | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 2: (13101, 'K', 1601, 1193132) vs (13101, 'K', 1601, 1193153) |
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
| snb-sf0.1 | lance-csr | custom/math/m3 | error | ValueError: Cypher syntax error at line 6, column 21: expected '(', 'IN', 'LIKE', 'ILIKE', 'CONTAINS', 'STARTS', 'ENDS', 'IS', '=', '<>', '!=', '<=', '>=', '<', '>', 'AND', 'OR', ',' or ')', found '^' |
| snb-sf0.1 | lance-csr | custom/strings/s1 | error | ValueError: Cypher syntax error at line 2, column 18: expected '(', 'CASE', '[', '{', 'reduce', 'all', 'any', 'none', 'single', '$', '"', ''', '-', 'true', 'false', 'null' or a name, found '~' |
| snb-sf0.1 | lance-csr | custom/strings/s2 | error | ValueError: Cypher syntax error at line 2, column 18: expected '(', 'CASE', '[', '{', 'reduce', 'all', 'any', 'none', 'single', '$', '"', ''', '-', 'true', 'false', 'null' or a name, found '~' |
| snb-sf0.1 | lance-csr | custom/strings/s6 | error | ValueError: Query planning error: Semantic analysis failed: WHERE clause error: Query planning error: Type mismatch in 'a.lastName + ", "': Utf8 and Utf8 RETURN clause error: Query planning error: Typ |
| finbench-sf0.1 | lance-csr | finbench/tcr3 | error | NotImplementedError: Unsupported Cypher feature: OPTIONAL MATCH as the first clause |
| snb-sf1 | ladybug | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 2: (13101, 'K', 1601, 1193132) vs (13101, 'K', 1601, 1193153) |
| snb-sf1 | lance-csr | custom/math/m3 | error | ValueError: Cypher syntax error at line 6, column 21: expected '(', 'IN', 'LIKE', 'ILIKE', 'CONTAINS', 'STARTS', 'ENDS', 'IS', '=', '<>', '!=', '<=', '>=', '<', '>', 'AND', 'OR', ',' or ')', found '^' |
| snb-sf1 | lance-csr | custom/strings/s1 | error | ValueError: Cypher syntax error at line 2, column 18: expected '(', 'CASE', '[', '{', 'reduce', 'all', 'any', 'none', 'single', '$', '"', ''', '-', 'true', 'false', 'null' or a name, found '~' |
| snb-sf1 | lance-csr | custom/strings/s2 | error | ValueError: Cypher syntax error at line 2, column 18: expected '(', 'CASE', '[', '{', 'reduce', 'all', 'any', 'none', 'single', '$', '"', ''', '-', 'true', 'false', 'null' or a name, found '~' |
| snb-sf1 | lance-csr | custom/strings/s6 | error | ValueError: Query planning error: Semantic analysis failed: WHERE clause error: Query planning error: Type mismatch in 'a.lastName + ", "': Utf8 and Utf8 RETURN clause error: Query planning error: Typ |
| snb-sf1 | relate | custom/degrees/d3 | error | RelateNativeError: NestedEvaluationBudgetExceeded: nested evaluation exceeds 1000000 passes per statement; nested subqueries compound per level (security budget). |
| snb-sf1 | relate | custom/degrees/d4 | error | RelateNativeError: This statement tried to build a single value of 256 MB. This is a safety limit protecting against memory exhaustion (not a database limit) — build the value in smaller pieces, or ra |
| snb-sf1 | relate | custom/sparse/p5 | timeout |  |
| snb-sf1 | relate | custom/strings/s3 | timeout |  |
| finbench-sf1 | lance-csr | finbench/tcr3 | error | NotImplementedError: Unsupported Cypher feature: OPTIONAL MATCH as the first clause |
