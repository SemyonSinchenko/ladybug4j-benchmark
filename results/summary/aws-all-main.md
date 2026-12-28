# Run `aws-all-main`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (7ec36e8)', 'ladybug4j-bolt': '0.1.0 (7ec36e8)', 'lance-csr': '0.20.0', 'neo4j-community': '2026.11.0', 'relate': '1.7.0', 'relate-bolt': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}
- Merged from runs ['aws-cx1', 'aws-rb-main', 'aws-l4j-main', 'aws-math-fix1', 'aws-main-try1'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| b1 | 46.9 | 8.8 | 5.2 | 5.9 | 93.5 | 93.5 | 29.2 | 33.1 |
| b2 | 215.2 | 117.5 | 35.0 | 22.8 | 493.1 | 492.5 | error | error |
| b3 | 102.7 | 18.9 | 6.8 | 10.4 | 227.4 | 227.1 | 30.7 | 30.9 |
| b4 | 183.8 | 12.9 | 26.9 | 11.7 | 563.9 | 566.0 | error | error |
| b5 | 16.4 | 16.8 | 9.4 | 12.6 | 121.9 | 137.6 | 20.6 | 23.4 |
| b6 | 45.3 | 1.9 | 5.1 | 16.2 | 12.1 | 13.5 |  |  |
| b7 | 210.9 | 22.4 | 18.5 | 18.6 | 962.7 | 948.1 |  |  |
| b8 | 529.5 | 25.1 | 29.2 | 12.7 | 1.51s | 1.50s |  |  |
| b9 | 364.5 | 28.3 | 27.0 | 16.6 | 511.3 | 523.6 |  |  |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 7.07× (9) | 8.56× (9) | 9.14× (9) | 0.46× (9) | 0.45× (9) | 1.62× (3) | 1.49× (3) |

## snb-sf0.1 — custom/degrees

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| d1 | 7.0 | 6.5 | 3.6 | 12.3 | 33.2 | 32.7 | 12.9 | 13.6 |
| d2 | 52.9 | 10.9 | 9.1 | 5.7 | 18.0 | 24.5 | 10.1 | 10.5 |
| d3 | 177.7 | 68.5 | 12.2 | 32.2 | 2.31s | 2.29s | 94.6 | 90.9 |
| d4 | 166.4 | 331.5 | 36.2 | 226.2 | 139.4 | 141.8 | 38.5 | error |
| d5 | 99.8 | 20.1 | 4.8 | 54.9 | 436.7 | 418.4 | 16.0 | 20.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 2.02× (5) | 6.89× (5) | 2.08× (5) | 0.42× (5) | 0.40× (5) | 2.70× (5) | 2.24× (4) |

## snb-sf0.1 — custom/extend

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| e1 | 1.4 | 1.8 | 3.1 | 4.1 | 0.3 | 0.5 | 7.0 | 7.9 |
| e2 | 2.2 | 1.7 | 4.6 | 3.1 | 0.6 | 0.9 | 4.8 | 6.4 |
| e3 | 2.9 | 2.8 | 6.7 | 5.1 | 5.2 | 5.4 | 7.4 | 11.3 |
| e4 | 1.0 | 1.6 | 14.3 | 2.5 | 0.2 | 0.4 | 5.0 | 6.8 |
| e5 | 6.5 | 8.2 | 6.0 | 6.2 | 1.9 | 2.2 | 18.2 | 22.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.87× (5) | 0.37× (5) | 0.57× (5) | 2.87× (5) | 1.95× (5) | 0.30× (5) | 0.23× (5) |

## snb-sf0.1 — custom/fanout

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| f1 | 109.9 | 23.0 | 15.3 | 17.7 | 25.3 | 25.6 | 11.2 | error |
| f2 | 86.0 | 12.4 | 9.8 | 14.8 | 8.2 | 8.8 | 6.0 | 5.4 |
| f3 | 51.8 | 8.4 | 17.4 | 10.2 | 15.4 | 16.1 | 15.7 | 18.8 |
| f4 | 10.9 | 5.9 | 10.3 | 5.1 | 4.2 | 4.4 | 5.4 | 8.5 |
| f5 | 9.7 | 3.0 | 5.7 | 3.3 | 3.5 | 3.9 | 4.7 | 5.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 4.13× (5) | 3.21× (5) | 4.09× (5) | 4.06× (5) | 3.82× (5) | 4.54× (5) | 3.12× (4) |

## snb-sf0.1 — custom/histogram

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| h1 | 27.1 | 24.9 | 4.3 | 9.2 | 60.7 | 67.0 | 4.5 | 6.2 |
| h2 | 186.2 | 88.3 | 8.7 | 24.7 | 13.9 | 14.2 | 10.2 | 11.9 |
| h3 | 201.3 | 15.1 | 10.1 | 15.8 | 19.3 | 19.8 | 5.3 | 6.2 |
| h4 | 282.9 | 11.0 | 10.7 | 14.7 | 2.14s | 2.16s | 3.5 | 12.5 |
| h5 | 37.6 | 13.7 | 7.0 | 9.7 | 11.4 | 11.9 | 5.0 | 6.7 |
| h6 | 48.7 | 8.7 | 6.6 | 6.3 | 8.6 | 9.4 | 5.0 | 6.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 4.79× (6) | 11.92× (6) | 7.41× (6) | 2.32× (6) | 2.21× (6) | 17.07× (6) | 11.29× (6) |

## snb-sf0.1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| m1 | 110.3 | 2.9 | 5.1 | 6.1 | 404.3 | 402.5 | 4.2 | error |
| m2 | 185.8 | 25.9 | 15.5 | 12.1 | 682.3 | 706.2 | error | error |
| m3 | 151.2 | 18.1 | 23.1 | error | 449.9 | 458.0 | error | error |
| m4 | 114.8 | 15.2 | 18.9 | 10.0 | 419.3 | 410.2 | error | error |
| m7 | 85.8 | 14.1 | 9.9 | 2.5 | 120.1 | 150.3 |  |  |
| m8 | 115.9 | 15.6 | 12.5 | 3.8 | 426.9 | 436.0 |  |  |
| m9 | 202.0 | 20.0 | 30.0 | 6.0 | 687.7 | 697.7 |  |  |
| m10 | n/i | 21.2 | 14.7 | n/i | n/i | n/i |  |  |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 9.68× (7) | 9.18× (7) | 21.99× (6) | 0.33× (7) | 0.31× (7) | 26.55× (1) | – |

## snb-sf0.1 — custom/sparse

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| p1 | 100.1 | 5.7 | 7.9 | 8.9 | 21.4 | 20.6 | 6.8 | 10.3 |
| p2 | 65.1 | 2.5 | 6.3 | 5.8 | 17.1 | 16.6 | 4.9 | 8.6 |
| p3 | 60.4 | 2.0 | 5.6 | 5.3 | 16.2 | 15.9 | 4.2 | 7.7 |
| p4 | 58.9 | 1.9 | 5.1 | 5.1 | 16.2 | 15.8 | 3.9 | 7.5 |
| p5 | 787.2 | 11.8 | 7.9 | 18.3 | 8.76s | 8.77s | 4.6 | 7.2 |
| p6 | 754.8 | 4.3 | 6.5 | 13.7 | 7.11s | 7.12s | 3.5 | 3.7 |
| p7 | 752.6 | 2.5 | 6.1 | 12.9 | 6.90s | 6.98s | 3.2 | 3.3 |
| p8 | 748.3 | 2.2 | 5.9 | 13.0 | 6.86s | 6.92s | 3.0 | 3.3 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 69.23× (8) | 36.28× (8) | 24.51× (8) | 0.64× (8) | 0.64× (8) | 55.77× (8) | 38.93× (8) |

## snb-sf0.1 — custom/strings

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| s1 | 251.8 | 12.3 | 20.3 | error | 109.3 | 119.3 | 40.7 | 41.6 |
| s2 | 270.7 | 14.5 | 25.7 | error | 18.0 | 19.2 | 51.4 | 52.9 |
| s3 | 138.3 | 38.6 | 20.8 | 251.4 | 13.65s | 13.61s | 52.1 | 53.7 |
| s4 | 11.0 | 3.7 | 8.0 | 8.3 | 9.0 | 10.3 | 3.4 | 2.9 |
| s5 | 45.8 | ~~10.8~~ ✗ | 8.1 | 9.6 | 116.8 | 120.5 | ~~7.9~~ ✗ | error |
| s6 | 6.8 | 3.8 | 3.7 | error | 69.2 | 68.9 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 5.93× (5) | 4.82× (6) | 1.52× (3) | 0.50× (6) | 0.48× (6) | 4.10× (4) | 4.17× (4) |

## snb-sf0.1 — custom/triangles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| t1 | 445.8 | 29.6 | 14.1 | 32.0 | 2.6 | 3.2 | 18.4 | 18.4 |
| t2 | 809.9 | 72.2 | 16.2 | 80.9 | 5.0 | 5.6 | 19.4 | 18.1 |
| t3 | 101.1 | 133.5 | 17.4 | 32.7 | 5.1 | 6.6 | 25.1 | 26.2 |
| t4 | 451.3 | 8.9 | 38.9 | 23.0 | 1.8 | 2.4 | 8.6 | 8.7 |
| t5 | 1.17s | 51.5 | 36.4 | 9.3 | 78.4 | 80.8 | 28.5 | 24.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 10.80× (5) | 20.24× (5) | 16.02× (5) | 72.79× (5) | 60.88× (5) | 24.43× (5) | 25.30× (5) |

## snb-sf0.1 — snb-interactive

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| ic1 | 2.6 | 13.2 | 15.2 | 53.8 | 2.1 | 2.1 | error | error |
| ic2 | 35.2 | 7.6 | 10.5 | 20.9 | 71.8 | 72.3 | error | error |
| ic3 | 155.2 | 51.8 | 21.3 | 89.0 | 456.8 | 455.4 | error | error |
| ic4 | 34.8 | 9.6 | 9.2 | 40.4 | 73.2 | 78.9 | 41.1 | error |
| ic5 | 416.2 | 88.7 | 20.0 | 58.7 | 661.8 | 653.2 | error | error |
| ic6 | 105.0 | 21.4 | 7.4 | 17.5 | 497.5 | 483.7 | error | error |
| ic7 | 7.0 | 36.5 | 13.0 | 35.6 | 8.5 | 8.9 | error | error |
| ic8 | 2.0 | 2.8 | 8.4 | 8.1 | 2.9 | 3.2 | 8.6 | 10.0 |
| ic9 | 139.6 | 51.4 | 21.0 | 28.4 | 357.1 | 354.4 | error | error |
| is1 | 0.5 | 0.7 | 1.3 | 2.4 | 0.1 | 0.3 | 1.5 | 1.5 |
| is2 | 1.3 | 12.8 | 15.1 | 20.0 | 1.6 | 1.9 | error | error |
| is3 | 2.5 | 1.1 | 2.0 | 2.4 | 1.0 | 2.9 | error | error |
| is4 | 0.4 | 12.2 | 1.8 | 3.3 | 0.0 | 0.2 | error | error |
| is5 | 0.4 | 1.5 | 1.3 | 3.3 | 0.1 | 0.3 | 1.4 | 1.4 |
| is6 | 0.4 | 9.9 | 7.7 | 5.7 | 0.1 | 0.3 | 7.5 | 7.8 |
| is7 | 0.6 | 3.5 | 8.7 | 6.8 | 1.1 | 1.5 | error | error |
| ic10 | 32.7 | 37.4 | 13.0 | 49.2 | 181.4 | 179.6 | error | error |
| ic11 | 5.2 | 4.2 | 5.3 | 15.9 | 18.0 | 18.4 | 12.9 | 8.5 |
| ic12 | 141.9 | 39.2 | 18.3 | 1.91s | 290.8 | 292.3 | error | error |
| ic13 | 0.6 | 0.9 | 11.6 | 2.3 | 0.1 | 0.3 | error | error |
| ic14 | 51.3 | 14.5 | 197.0 | 124.8 | 115.7 | 112.4 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (21) | 0.80× (21) | 0.81× (21) | 0.39× (21) | 1.03× (21) | 0.64× (21) | 0.28× (6) | 0.23× (5) |

## finbench-sf0.1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| m5 | 68.2 | 14.2 | 6.9 | 6.1 | 178.8 | 176.6 | 56.2 | 56.7 |
| m6 | n/i | 9.7 | 6.2 | n/i | n/i | n/i | 37.6 | 38.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 4.81× (1) | 9.81× (1) | 11.12× (1) | 0.38× (1) | 0.39× (1) | 1.21× (1) | 1.20× (1) |

## finbench-sf0.1 — custom/timepaths

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| tp1 | 299.0 | 9.5 | 8.1 | ~~8.5~~ ✗ | 270.3 | 261.2 |  |  |
| tp2 | 548.5 | 20.9 | 10.1 | ~~12.7~~ ✗ | 616.0 | 596.7 |  |  |
| tp3 | 215.5 | 10.4 | 8.0 | 8.6 | 186.9 | 181.8 |  |  |
| tp4 | n/i | 11.9 | 13.3 | n/i | n/i | n/i |  |  |
| tp5 | 114.3 | 20.9 | 9.0 | 8.8 | 182.2 | 181.3 |  |  |
| tp6 | 195.3 | 26.9 | 10.7 | 12.6 | 16.4 | 16.8 |  |  |
| tp7 | 162.3 | 6.2 | 6.7 | 7.2 | 113.6 | 111.4 |  |  |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 16.16× (6) | 25.89× (6) | 18.29× (4) | 1.52× (6) | 1.54× (6) | – | – |

## finbench-sf0.1 — finbench

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| tcr1 | 2.0 | 5.3 | 3.7 | 28.8 | 0.4 | 0.6 | error | error |
| tcr2 | 1.0 | 7.3 | 4.6 | 35.3 | 455.1 | 476.2 | error | error |
| tcr3 | 1.1 | 2.0 | 3.2 | error | 0.0 | 0.3 | error | error |
| tcr4 | 0.9 | 4.2 | 3.1 | 20.2 | 0.1 | 0.3 | error | error |
| tcr5 | 0.8 | 5.3 | 3.8 | 41.6 | 1.1 | 1.3 | error | error |
| tcr6 | 1.1 | 1.7 | 2.7 | 7.2 | 0.2 | 0.4 | error | error |
| tcr7 | 0.9 | 2.4 | 2.6 | 14.2 | 0.1 | 0.3 | error | error |
| tcr8 | 0.8 | 8.3 | 5.0 | 26.3 | 0.5 | 0.7 | error | error |
| tcr9 | 0.9 | 5.1 | 3.3 | 33.3 | 0.2 | 0.4 | error | error |
| tsr1 | 0.7 | 0.7 | 0.6 | 1.4 | 0.0 | 0.2 | 3.2 | 3.8 |
| tsr2 | 2.9 | 2.6 | 2.5 | 15.6 | 0.5 | 0.7 | error | error |
| tsr3 | 0.9 | 2.9 | 2.1 | 14.9 | 0.5 | 0.7 | error | error |
| tsr4 | 2.9 | 1.0 | 1.3 | 4.5 | 0.4 | 0.7 | error | error |
| tsr5 | 0.8 | 1.0 | 1.4 | 4.4 | 0.4 | 0.7 | error | error |
| tsr6 | 0.7 | 0.9 | 2.9 | 4.5 | 0.4 | 0.6 | 6.4 | 8.0 |
| tcr10 | 2.0 | 4.3 | 3.3 | 38.9 | 0.2 | 0.4 | error | error |
| tcr11 | 1.3 | 3.7 | 2.7 | 8.0 | 0.2 | 0.4 | error | error |
| tcr12 | 1.1 | 1.1 | 3.7 | 3.9 | 0.1 | 0.3 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (18) | 0.44× (18) | 0.43× (18) | 0.09× (17) | 3.52× (18) | 1.65× (18) | 0.15× (2) | 0.13× (2) |

## snb-sf1 — custom/boolean

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| b1 | 527.3 | 17.4 | 13.9 | 17.3 | 1.19s | 1.15s | 70.7 | 83.1 |
| b2 | 3.55s | 437.3 | 82.4 | 140.4 | 8.49s | 8.47s | error | error |
| b3 | 1.76s | 46.5 | 19.7 | 24.0 | 2.90s | 2.87s | 52.8 | 71.2 |
| b4 | 1.24s | 43.3 | 51.9 | 45.9 | 4.34s | 4.39s | error | error |
| b5 | 109.4 | 74.0 | 16.6 | 53.4 | 2.30s | 2.37s | 50.1 | 46.5 |
| b6 | 418.8 | 46.6 | 18.6 | 106.0 | 46.4 | 62.9 |  |  |
| b7 | 2.50s | 171.2 | 26.7 | 80.6 | 11.43s | 11.00s |  |  |
| b8 | 5.49s | 173.9 | 31.7 | 30.7 | 17.39s | 16.95s |  |  |
| b9 | 3.97s | 192.9 | 31.7 | 37.6 | 3.84s | 4.03s |  |  |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 14.78× (9) | 46.67× (9) | 26.85× (9) | 0.46× (9) | 0.45× (9) | 8.16× (3) | 7.17× (3) |

## snb-sf1 — custom/degrees

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| d1 | 63.4 | 10.8 | 6.6 | 39.5 | 350.0 | 345.3 | 22.0 | 20.8 |
| d2 | 950.9 | 54.6 | 20.8 | 15.3 | 212.5 | 268.5 | 35.4 | 33.4 |
| d3 | 1.85s | 481.9 | 27.0 | 182.5 | error | error | 464.2 | 466.1 |
| d4 | 8.69s | 4.17s | 772.3 | 4.71s | error | error | 1.31s | error |
| d5 | 1.37s | 42.6 | 7.0 | 212.2 | 5.47s | 5.41s | 43.4 | 52.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 7.66× (5) | 36.68× (5) | 6.55× (5) | 0.59× (3) | 0.55× (3) | 9.17× (5) | 9.74× (4) |

## snb-sf1 — custom/extend

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| e1 | 1.4 | 1.9 | 4.7 | 4.9 | 0.3 | 0.6 | 5.3 | 5.8 |
| e2 | 4.1 | 2.1 | 5.6 | 4.1 | 1.8 | 2.0 | 5.2 | 6.7 |
| e3 | 7.0 | 4.6 | 9.3 | 6.1 | 20.2 | 20.2 | 10.9 | 15.2 |
| e4 | 0.9 | 1.7 | 15.3 | 5.1 | 0.2 | 0.4 | 30.7 | 32.4 |
| e5 | 35.2 | 50.8 | 10.1 | 11.1 | 16.4 | 17.2 | 55.0 | 60.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.96× (5) | 0.51× (5) | 0.71× (5) | 2.06× (5) | 1.54× (5) | 0.30× (5) | 0.25× (5) |

## snb-sf1 — custom/fanout

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| f1 | 1.12s | 205.3 | 36.9 | 108.1 | 190.4 | 198.2 | 63.6 | error |
| f2 | 2.29s | 42.7 | 126.2 | 246.0 | 160.9 | 168.3 | 38.6 | 39.0 |
| f3 | 763.8 | 58.5 | 117.4 | 97.7 | 248.9 | 255.3 | 100.8 | 103.7 |
| f4 | 132.4 | 19.9 | 72.8 | 33.1 | 140.1 | 142.2 | 17.2 | 21.4 |
| f5 | 52.7 | 10.2 | 18.2 | 7.4 | 21.2 | 22.6 | 15.4 | 17.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 10.56× (5) | 7.17× (5) | 7.36× (5) | 3.60× (5) | 3.47× (5) | 11.59× (5) | 9.52× (4) |

## snb-sf1 — custom/histogram

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| h1 | 919.3 | 115.3 | 7.6 | 21.2 | 1.56s | 1.58s | 35.4 | 36.9 |
| h2 | 4.97s | 748.4 | 73.8 | 414.2 | 357.9 | 367.0 | 114.7 | 121.5 |
| h3 | 5.18s | 43.8 | 140.6 | 262.1 | 450.8 | 467.6 | 36.5 | 36.8 |
| h4 | 7.81s | 26.8 | 162.4 | 231.0 | 66.13s | 65.51s | 31.0 | 31.3 |
| h5 | 727.3 | 45.9 | 59.8 | 18.1 | 238.2 | 253.5 | 16.2 | 16.0 |
| h6 | 535.8 | 25.9 | 23.9 | 27.2 | 46.0 | 45.9 | 35.3 | 36.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 29.05× (6) | 39.69× (6) | 25.50× (6) | 2.71× (6) | 2.65× (6) | 54.92× (6) | 53.59× (6) |

## snb-sf1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| m1 | 1.15s | 6.7 | 11.6 | 22.8 | 4.42s | 4.51s | 15.6 | error |
| m2 | 1.78s | 220.7 | 30.8 | 26.2 | 7.96s | 7.47s | error | error |
| m3 | 1.66s | 132.6 | 29.5 | error | 7.34s | 7.35s | error | error |
| m4 | 1.39s | 158.4 | 40.1 | 77.7 | 5.27s | 5.29s | error | error |
| m7 | 953.6 | 128.2 | 22.0 | 11.0 | 3.54s | 3.51s |  |  |
| m8 | 1.24s | 129.3 | 24.7 | 13.2 | 6.16s | 6.15s |  |  |
| m9 | 2.15s | 145.0 | 35.5 | 16.1 | 9.30s | 9.15s |  |  |
| m10 | n/i | 187.3 | 21.9 | n/i | n/i | n/i |  |  |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 14.88× (7) | 54.75× (7) | 63.69× (6) | 0.24× (7) | 0.24× (7) | 73.89× (1) | – |

## snb-sf1 — custom/sparse

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| p1 | 2.08s | 80.7 | 22.6 | 55.4 | 97.0 | 96.8 | 21.7 | 21.3 |
| p2 | 1.05s | 25.0 | 10.5 | 16.7 | 94.4 | 91.7 | 10.7 | 10.5 |
| p3 | 937.7 | 16.8 | 9.4 | 13.1 | 89.1 | 86.8 | 9.2 | 8.3 |
| p4 | 926.6 | 15.0 | 9.2 | 12.0 | 84.7 | 81.0 | 7.6 | 8.5 |
| p5 | 18.38s | 48.4 | 20.8 | 396.8 | timeout | timeout | 22.9 | 23.2 |
| p6 | 17.40s | 15.6 | 10.9 | 206.8 | 251.05s | 253.88s | 8.0 | 10.8 |
| p7 | 17.32s | 5.8 | 9.8 | 186.8 | 243.11s | 245.16s | 5.0 | 4.9 |
| p8 | 17.34s | 4.4 | 9.5 | 180.3 | 240.98s | 244.34s | 4.6 | 4.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 256.15× (8) | 378.37× (8) | 67.89× (8) | 1.38× (7) | 1.40× (7) | 476.85× (8) | 457.43× (8) |

## snb-sf1 — custom/strings

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| s1 | 3.00s | 52.5 | 43.0 | error | 2.12s | 2.24s | 256.4 | 255.8 |
| s2 | 3.20s | 55.0 | 27.9 | error | 237.0 | 258.3 | 488.6 | 488.2 |
| s3 | 3.94s | 374.8 | 38.5 | 2.08s | timeout | timeout | 1.43s | 1.39s |
| s4 | 40.2 | 3.9 | 11.7 | 10.6 | 6.72s | 6.78s | 7.6 | 3.7 |
| s5 | 463.1 | ~~42.8~~ ✗ | 9.0 | 71.8 | 1.27s | 1.32s | ~~32.1~~ ✗ | error |
| s6 | 82.8 | 9.1 | 8.0 | error | 878.2 | 852.0 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 20.11× (5) | 33.87× (6) | 3.59× (3) | 0.33× (5) | 0.32× (5) | 5.78× (4) | 6.95× (4) |

## snb-sf1 — custom/triangles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| t1 | 15.34s | 537.8 | 311.1 | 557.1 | 34.9 | 40.1 | 111.6 | 114.3 |
| t2 | 30.68s | 802.5 | 229.9 | 2.04s | 72.1 | 81.1 | 105.1 | 105.0 |
| t3 | 2.18s | 822.0 | 48.0 | 591.1 | 109.4 | 125.5 | 374.8 | 362.7 |
| t4 | 9.23s | 21.5 | 1.26s | 127.0 | 31.7 | 38.0 | 25.9 | 34.2 |
| t5 | 8.94s | 522.7 | 120.7 | 76.5 | 246.6 | 298.7 | 244.4 | 240.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 29.22× (5) | 43.83× (5) | 26.48× (5) | 131.57× (5) | 112.87× (5) | 78.82× (5) | 74.98× (5) |

## snb-sf1 — snb-interactive

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| ic1 | 15.3 | 25.3 | 20.1 | 63.2 | 13.4 | 13.7 | error | error |
| ic2 | 151.9 | 27.0 | 19.9 | 186.0 | 410.7 | 433.1 | error | error |
| ic3 | 1.45s | 327.6 | 43.2 | 245.8 | 4.95s | 5.08s | error | error |
| ic4 | 179.1 | 31.8 | 15.7 | 160.1 | 490.1 | 510.9 | 39.9 | error |
| ic5 | 10.38s | 682.3 | 45.9 | 233.4 | 8.28s | 8.60s | error | error |
| ic6 | 1.07s | 80.8 | 11.5 | 90.8 | 4.67s | 4.72s | error | error |
| ic7 | 41.2 | 270.0 | 21.6 | 86.0 | 44.8 | 47.0 | error | error |
| ic8 | 6.1 | 7.0 | 12.0 | 14.8 | 18.1 | 19.8 | 14.8 | 14.9 |
| ic9 | 1.32s | 306.9 | 34.8 | 266.2 | 3.83s | 3.92s | error | error |
| is1 | 0.5 | 0.7 | 1.4 | 2.5 | 0.1 | 0.3 | 1.6 | 1.5 |
| is2 | 3.0 | 7.8 | 28.3 | 48.3 | 6.0 | 6.7 | error | error |
| is3 | 11.1 | 2.9 | 2.3 | 2.8 | 2.7 | 7.4 | error | error |
| is4 | 0.4 | 42.0 | 1.9 | 9.5 | 0.0 | 0.2 | error | error |
| is5 | 0.4 | 4.2 | 1.3 | 7.7 | 0.1 | 0.3 | 2.1 | 2.5 |
| is6 | 0.4 | 79.7 | 15.7 | 11.0 | 0.1 | 0.3 | 40.8 | 40.9 |
| is7 | 0.6 | 5.3 | 11.8 | 11.3 | 2.9 | 3.1 | error | error |
| ic10 | 326.7 | 159.5 | 17.6 | 97.3 | 4.21s | 4.24s | error | error |
| ic11 | 30.8 | 9.7 | 6.6 | 42.8 | 108.6 | 109.6 | 12.0 | 11.9 |
| ic12 | 1.02s | 116.3 | 40.0 | 9.83s | 1.30s | 1.31s | error | error |
| ic13 | 0.6 | 1.4 | 35.1 | 2.5 | 0.2 | 0.4 | error | error |
| ic14 | 847.3 | 71.7 | 5.88s | 263.3 | 2.29s | 2.34s | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (21) | 1.03× (21) | 1.78× (21) | 0.61× (21) | 0.90× (21) | 0.58× (21) | 0.38× (6) | 0.23× (5) |

## finbench-sf1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| m5 | 614.9 | 33.1 | 35.5 | 12.5 | 1.96s | 1.98s | 79.0 | 84.1 |
| m6 | n/i | 23.4 | 33.4 | n/i | n/i | n/i | 52.0 | 55.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 18.57× (1) | 17.33× (1) | 49.09× (1) | 0.31× (1) | 0.31× (1) | 7.78× (1) | 7.31× (1) |

## finbench-sf1 — custom/timepaths

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| tp1 | 2.70s | 17.4 | 40.6 | ~~24.5~~ ✗ | 3.05s | 3.01s |  |  |
| tp2 | 4.76s | 36.1 | 65.7 | ~~45.0~~ ✗ | 7.00s | 6.90s |  |  |
| tp3 | 1.95s | 18.6 | 44.9 | ~~18.3~~ ✗ | 2.01s | 1.99s |  |  |
| tp4 | n/i | 21.3 | 94.7 | n/i | n/i | n/i |  |  |
| tp5 | 1.08s | 26.6 | 35.3 | 25.7 | 1.91s | 1.91s |  |  |
| tp6 | 1.66s | 40.3 | 49.5 | 30.2 | 278.5 | 268.7 |  |  |
| tp7 | 1.28s | 14.8 | 28.0 | 16.2 | 1.25s | 1.24s |  |  |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 82.40× (6) | 46.33× (6) | 56.85× (3) | 1.13× (6) | 1.14× (6) | – | – |

## finbench-sf1 — finbench

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| tcr1 | 1.9 | 6.3 | 4.1 | 31.6 | 0.6 | 0.8 | error | error |
| tcr2 | 1.2 | 8.1 | 5.3 | 38.8 | 6.35s | 6.56s | error | error |
| tcr3 | 1.1 | 2.0 | 4.2 | error | 0.0 | 0.3 | error | error |
| tcr4 | 0.8 | 5.8 | 3.8 | 19.1 | 0.1 | 0.3 | error | error |
| tcr5 | 1.0 | 6.9 | 4.7 | 47.0 | 2.0 | 2.2 | error | error |
| tcr6 | 0.8 | 1.8 | 2.7 | 7.4 | 0.2 | 0.4 | error | error |
| tcr7 | 0.9 | 2.4 | 3.1 | 14.9 | 0.1 | 0.4 | error | error |
| tcr8 | 0.7 | 8.4 | 6.1 | 40.0 | 0.5 | 0.8 | error | error |
| tcr9 | 0.8 | 5.0 | 3.7 | 33.3 | 0.2 | 0.4 | error | error |
| tsr1 | 0.7 | 0.7 | 0.7 | 1.7 | 0.0 | 0.2 | 4.0 | 3.6 |
| tsr2 | 2.2 | 2.6 | 3.0 | 16.8 | 0.7 | 1.0 | error | error |
| tsr3 | 1.3 | 3.0 | 2.6 | 17.1 | 1.1 | 1.3 | error | error |
| tsr4 | 4.9 | 1.2 | 1.5 | 4.4 | 0.6 | 0.9 | error | error |
| tsr5 | 1.1 | 1.2 | 1.9 | 5.2 | 0.8 | 1.1 | error | error |
| tsr6 | 1.1 | 1.4 | 3.7 | 5.3 | 1.4 | 1.6 | 6.8 | 9.4 |
| tcr10 | 1.9 | 4.6 | 3.5 | 39.8 | 0.2 | 0.4 | error | error |
| tcr11 | 1.4 | 3.2 | 2.8 | 9.5 | 0.2 | 0.4 | error | error |
| tcr12 | 1.1 | 1.1 | 4.2 | 4.1 | 0.1 | 0.3 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (18) | 0.43× (18) | 0.39× (18) | 0.09× (17) | 2.51× (18) | 1.23× (18) | 0.16× (2) | 0.15× (2) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| finbench-sf0.1 | lance-csr | custom/timepaths/tp1 | ok | mismatch vs neo4j-community: b0: row 0: (220622750000.0, 43764) vs (220645695000.0, 43768) |
| finbench-sf0.1 | lance-csr | custom/timepaths/tp2 | ok | mismatch vs neo4j-community: b0: row 0: (303967542000.0, 60909) vs (304043641000.0, 60924) |
| finbench-sf1 | lance-csr | custom/timepaths/tp1 | ok | mismatch vs neo4j-community: b0: row 0: (2183745010000.0, 435980) vs (2183841530000.0, 435997) |
| finbench-sf1 | lance-csr | custom/timepaths/tp2 | ok | mismatch vs neo4j-community: b0: row 0: (2844260730000.0, 570025) vs (2844576730000.0, 570436) |
| finbench-sf1 | lance-csr | custom/timepaths/tp3 | ok | mismatch vs neo4j-community: b0: row 0: (26504, 0.995563423, 83288436600.0) vs (26505, 0.995563423, 83290292000.0) |
| snb-sf1 | relate-bolt | custom/degrees/d3 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.ClientError.Statement.SemanticError" }), BoltStr |
| snb-sf1 | relate-bolt | custom/degrees/d4 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "This statement tried to build a single value of 2 |
| snb-sf1 | relate-bolt | custom/sparse/p5 | timeout |  |
| snb-sf1 | relate-bolt | custom/strings/s3 | timeout |  |
| snb-sf0.1 | ladybug4j | custom/boolean/b2 | error | UnsupportedFeatureError: LBJ-binder-unsupported-expressions: unsupported feature: binder.UnsupportedExpressions (LBJ-binder-unsupported-expressions): XOR operator: p.gender = c.gender XOR p.browserUse |
| snb-sf0.1 | ladybug4j | custom/boolean/b4 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is not implemented |
| snb-sf0.1 | ladybug4j | custom/math/m2 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function FLOOR is not implemented |
| snb-sf0.1 | ladybug4j | custom/math/m3 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function LN is not implemented |
| snb-sf0.1 | ladybug4j | custom/math/m4 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ABS is not implemented |
| snb-sf0.1 | ladybug4j | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 5: (1178, 'I', 1063, 107963) vs (1178, 'I', 1063, 107974) |
| snb-sf0.1 | ladybug4j | custom/strings/s6 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function +(STRING,STRING) -> STRING is n |
| snb-sf0.1 | ladybug4j | snb-interactive/ic1 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function STRUCT_EXTRACT over NODE: frien |
| snb-sf0.1 | ladybug4j | snb-interactive/ic10 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 107 of pipeline 25 failed: java.lang.IllegalArgumentException: slot 9 is already filled |
| snb-sf0.1 | ladybug4j | snb-interactive/ic12 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is not implemented |
| snb-sf0.1 | ladybug4j | snb-interactive/ic13 | error | UnsupportedFeatureError: LBJ-binder-unsupported-types: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): path value path over the undirected pattern path used as IS_NULL ope |
| snb-sf0.1 | ladybug4j | snb-interactive/ic14 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function LABEL is not implemented |
| snb-sf0.1 | ladybug4j | snb-interactive/ic2 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is not implemented |
| snb-sf0.1 | ladybug4j | snb-interactive/ic3 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is not implemented |
| snb-sf0.1 | ladybug4j | snb-interactive/ic5 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is not implemented |
| snb-sf0.1 | ladybug4j | snb-interactive/ic6 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is not implemented |
| snb-sf0.1 | ladybug4j | snb-interactive/ic7 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function FLOOR is not implemented |
| snb-sf0.1 | ladybug4j | snb-interactive/ic9 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is not implemented |
| snb-sf0.1 | ladybug4j | snb-interactive/is2 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is not implemented |
| snb-sf0.1 | ladybug4j | snb-interactive/is3 | error | Ladybug4jError: LBJ-client-internal: io.github.semyonsinchenko.ladybug4j.planner.PlannerInvariantException: optimizer pass JoinOrder: PLANNER_OUTPUT checkpoint, operator #0 QUERY_PRIMARY_KEY_LOOKUP: f |
| snb-sf0.1 | ladybug4j | snb-interactive/is4 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is not implemented |
| snb-sf0.1 | ladybug4j | snb-interactive/is7 | error | UnsupportedFeatureError: LBJ-binder-unsupported-types: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): undirected relationship value r used as IS_NULL operand |
| snb-sf0.1 | ladybug4j-bolt | custom/boolean/b2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedExpressions (LBJ-binder-unsupported-expressions): XOR operator: p.gender = c.gender |
| snb-sf0.1 | ladybug4j-bolt | custom/boolean/b4 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is  |
| snb-sf0.1 | ladybug4j-bolt | custom/degrees/d4 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'totalN2' has type INT128, which has values outsid |
| snb-sf0.1 | ladybug4j-bolt | custom/fanout/f1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'totalLength' has type INT128, which has values ou |
| snb-sf0.1 | ladybug4j-bolt | custom/math/m1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'intDiv' has type INT128, which has values outside |
| snb-sf0.1 | ladybug4j-bolt | custom/math/m2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function FLOOR is not |
| snb-sf0.1 | ladybug4j-bolt | custom/math/m3 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function LN is not im |
| snb-sf0.1 | ladybug4j-bolt | custom/math/m4 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ABS is not i |
| snb-sf0.1 | ladybug4j-bolt | custom/strings/s5 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'totalLength' has type INT128, which has values ou |
| snb-sf0.1 | ladybug4j-bolt | custom/strings/s6 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function +(STRING,STR |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function STRUCT_EXTRA |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic10 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'commonInterestScore' has type INT128, which has v |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic12 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is n |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic13 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): path value path over the undirected pattern p |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic14 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function LABEL is not |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is  |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic3 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is n |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic4 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'postCount' has type INT128, which has values outs |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic5 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is n |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic6 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is n |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic7 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function FLOOR is not |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic9 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is n |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/is2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is  |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/is3 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: io.github.semyonsinchenko.ladybug4j.planner.PlannerInvariantException: optimizer pass JoinOrder: PLANNER_OUTPUT checkpoint, operator #0 |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/is4 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is  |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/is7 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): undirected relationship value r used as IS_NU |
| finbench-sf0.1 | ladybug4j | finbench/tcr1 | error | UnsupportedFeatureError: LBJ-binder-unsupported-expressions: unsupported feature: binder.UnsupportedExpressions (LBJ-binder-unsupported-expressions): named path p carried through WITH |
| finbench-sf0.1 | ladybug4j | finbench/tcr10 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf0.1 | ladybug4j | finbench/tcr11 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf0.1 | ladybug4j | finbench/tcr12 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf0.1 | ladybug4j | finbench/tcr2 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf0.1 | ladybug4j | finbench/tcr3 | error | UnsupportedFeatureError: LBJ-binder-unsupported-patterns: unsupported feature: binder.UnsupportedPatterns (LBJ-binder-unsupported-patterns): named path p in OPTIONAL MATCH SourceSpan[startOffset=15, e |
| finbench-sf0.1 | ladybug4j | finbench/tcr4 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf0.1 | ladybug4j | finbench/tcr5 | error | UnsupportedFeatureError: LBJ-binder-unsupported-expressions: unsupported feature: binder.UnsupportedExpressions (LBJ-binder-unsupported-expressions): named path p carried through WITH |
| finbench-sf0.1 | ladybug4j | finbench/tcr6 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf0.1 | ladybug4j | finbench/tcr7 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is not implemented |
| finbench-sf0.1 | ladybug4j | finbench/tcr8 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf0.1 | ladybug4j | finbench/tcr9 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is not implemented |
| finbench-sf0.1 | ladybug4j | finbench/tsr2 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf0.1 | ladybug4j | finbench/tsr3 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf0.1 | ladybug4j | finbench/tsr4 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf0.1 | ladybug4j | finbench/tsr5 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf0.1 | ladybug4j-bolt | finbench/tcr1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedExpressions (LBJ-binder-unsupported-expressions): named path p carried through WITH |
| finbench-sf0.1 | ladybug4j-bolt | finbench/tcr10 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf0.1 | ladybug4j-bolt | finbench/tcr11 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf0.1 | ladybug4j-bolt | finbench/tcr12 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf0.1 | ladybug4j-bolt | finbench/tcr2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf0.1 | ladybug4j-bolt | finbench/tcr3 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedPatterns (LBJ-binder-unsupported-patterns): named path p in OPTIONAL MATCH SourceSp |
| finbench-sf0.1 | ladybug4j-bolt | finbench/tcr4 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf0.1 | ladybug4j-bolt | finbench/tcr5 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedExpressions (LBJ-binder-unsupported-expressions): named path p carried through WITH |
| finbench-sf0.1 | ladybug4j-bolt | finbench/tcr6 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf0.1 | ladybug4j-bolt | finbench/tcr7 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is  |
| finbench-sf0.1 | ladybug4j-bolt | finbench/tcr8 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf0.1 | ladybug4j-bolt | finbench/tcr9 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is  |
| finbench-sf0.1 | ladybug4j-bolt | finbench/tsr2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf0.1 | ladybug4j-bolt | finbench/tsr3 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf0.1 | ladybug4j-bolt | finbench/tsr4 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf0.1 | ladybug4j-bolt | finbench/tsr5 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| snb-sf1 | ladybug4j | custom/boolean/b2 | error | UnsupportedFeatureError: LBJ-binder-unsupported-expressions: unsupported feature: binder.UnsupportedExpressions (LBJ-binder-unsupported-expressions): XOR operator: p.gender = c.gender XOR p.browserUse |
| snb-sf1 | ladybug4j | custom/boolean/b4 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is not implemented |
| snb-sf1 | ladybug4j | custom/math/m2 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function FLOOR is not implemented |
| snb-sf1 | ladybug4j | custom/math/m3 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function LN is not implemented |
| snb-sf1 | ladybug4j | custom/math/m4 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ABS is not implemented |
| snb-sf1 | ladybug4j | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 2: (13101, 'K', 1601, 1193132) vs (13101, 'K', 1601, 1193153) |
| snb-sf1 | ladybug4j | custom/strings/s6 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function +(STRING,STRING) -> STRING is n |
| snb-sf1 | ladybug4j | snb-interactive/ic1 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function STRUCT_EXTRACT over NODE: frien |
| snb-sf1 | ladybug4j | snb-interactive/ic10 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 107 of pipeline 25 failed: java.lang.IllegalArgumentException: slot 9 is already filled |
| snb-sf1 | ladybug4j | snb-interactive/ic12 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is not implemented |
| snb-sf1 | ladybug4j | snb-interactive/ic13 | error | UnsupportedFeatureError: LBJ-binder-unsupported-types: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): path value path over the undirected pattern path used as IS_NULL ope |
| snb-sf1 | ladybug4j | snb-interactive/ic14 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function LABEL is not implemented |
| snb-sf1 | ladybug4j | snb-interactive/ic2 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is not implemented |
| snb-sf1 | ladybug4j | snb-interactive/ic3 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is not implemented |
| snb-sf1 | ladybug4j | snb-interactive/ic5 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is not implemented |
| snb-sf1 | ladybug4j | snb-interactive/ic6 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is not implemented |
| snb-sf1 | ladybug4j | snb-interactive/ic7 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function FLOOR is not implemented |
| snb-sf1 | ladybug4j | snb-interactive/ic9 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is not implemented |
| snb-sf1 | ladybug4j | snb-interactive/is2 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is not implemented |
| snb-sf1 | ladybug4j | snb-interactive/is3 | error | Ladybug4jError: LBJ-client-internal: io.github.semyonsinchenko.ladybug4j.planner.PlannerInvariantException: optimizer pass JoinOrder: PLANNER_OUTPUT checkpoint, operator #0 QUERY_PRIMARY_KEY_LOOKUP: f |
| snb-sf1 | ladybug4j | snb-interactive/is4 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is not implemented |
| snb-sf1 | ladybug4j | snb-interactive/is7 | error | UnsupportedFeatureError: LBJ-binder-unsupported-types: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): undirected relationship value r used as IS_NULL operand |
| snb-sf1 | ladybug4j-bolt | custom/boolean/b2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedExpressions (LBJ-binder-unsupported-expressions): XOR operator: p.gender = c.gender |
| snb-sf1 | ladybug4j-bolt | custom/boolean/b4 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is  |
| snb-sf1 | ladybug4j-bolt | custom/degrees/d4 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'totalN2' has type INT128, which has values outsid |
| snb-sf1 | ladybug4j-bolt | custom/fanout/f1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'totalLength' has type INT128, which has values ou |
| snb-sf1 | ladybug4j-bolt | custom/math/m1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'intDiv' has type INT128, which has values outside |
| snb-sf1 | ladybug4j-bolt | custom/math/m2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function FLOOR is not |
| snb-sf1 | ladybug4j-bolt | custom/math/m3 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function LN is not im |
| snb-sf1 | ladybug4j-bolt | custom/math/m4 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ABS is not i |
| snb-sf1 | ladybug4j-bolt | custom/strings/s5 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'totalLength' has type INT128, which has values ou |
| snb-sf1 | ladybug4j-bolt | custom/strings/s6 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function +(STRING,STR |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function STRUCT_EXTRA |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic10 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'commonInterestScore' has type INT128, which has v |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic12 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is n |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic13 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): path value path over the undirected pattern p |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic14 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function LABEL is not |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is  |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic3 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is n |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic4 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'postCount' has type INT128, which has values outs |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic5 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is n |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic6 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is n |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic7 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function FLOOR is not |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic9 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is n |
| snb-sf1 | ladybug4j-bolt | snb-interactive/is2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is  |
| snb-sf1 | ladybug4j-bolt | snb-interactive/is3 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: io.github.semyonsinchenko.ladybug4j.planner.PlannerInvariantException: optimizer pass JoinOrder: PLANNER_OUTPUT checkpoint, operator #0 |
| snb-sf1 | ladybug4j-bolt | snb-interactive/is4 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is  |
| snb-sf1 | ladybug4j-bolt | snb-interactive/is7 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): undirected relationship value r used as IS_NU |
| finbench-sf1 | ladybug4j | finbench/tcr1 | error | UnsupportedFeatureError: LBJ-binder-unsupported-expressions: unsupported feature: binder.UnsupportedExpressions (LBJ-binder-unsupported-expressions): named path p carried through WITH |
| finbench-sf1 | ladybug4j | finbench/tcr10 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf1 | ladybug4j | finbench/tcr11 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf1 | ladybug4j | finbench/tcr12 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf1 | ladybug4j | finbench/tcr2 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf1 | ladybug4j | finbench/tcr3 | error | UnsupportedFeatureError: LBJ-binder-unsupported-patterns: unsupported feature: binder.UnsupportedPatterns (LBJ-binder-unsupported-patterns): named path p in OPTIONAL MATCH SourceSpan[startOffset=15, e |
| finbench-sf1 | ladybug4j | finbench/tcr4 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf1 | ladybug4j | finbench/tcr5 | error | UnsupportedFeatureError: LBJ-binder-unsupported-expressions: unsupported feature: binder.UnsupportedExpressions (LBJ-binder-unsupported-expressions): named path p carried through WITH |
| finbench-sf1 | ladybug4j | finbench/tcr6 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf1 | ladybug4j | finbench/tcr7 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is not implemented |
| finbench-sf1 | ladybug4j | finbench/tcr8 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf1 | ladybug4j | finbench/tcr9 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is not implemented |
| finbench-sf1 | ladybug4j | finbench/tsr2 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf1 | ladybug4j | finbench/tsr3 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf1 | ladybug4j | finbench/tsr4 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf1 | ladybug4j | finbench/tsr5 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not implemented |
| finbench-sf1 | ladybug4j-bolt | finbench/tcr1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedExpressions (LBJ-binder-unsupported-expressions): named path p carried through WITH |
| finbench-sf1 | ladybug4j-bolt | finbench/tcr10 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf1 | ladybug4j-bolt | finbench/tcr11 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf1 | ladybug4j-bolt | finbench/tcr12 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf1 | ladybug4j-bolt | finbench/tcr2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf1 | ladybug4j-bolt | finbench/tcr3 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedPatterns (LBJ-binder-unsupported-patterns): named path p in OPTIONAL MATCH SourceSp |
| finbench-sf1 | ladybug4j-bolt | finbench/tcr4 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf1 | ladybug4j-bolt | finbench/tcr5 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedExpressions (LBJ-binder-unsupported-expressions): named path p carried through WITH |
| finbench-sf1 | ladybug4j-bolt | finbench/tcr6 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf1 | ladybug4j-bolt | finbench/tcr7 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is  |
| finbench-sf1 | ladybug4j-bolt | finbench/tcr8 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf1 | ladybug4j-bolt | finbench/tcr9 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is  |
| finbench-sf1 | ladybug4j-bolt | finbench/tsr2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf1 | ladybug4j-bolt | finbench/tsr3 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf1 | ladybug4j-bolt | finbench/tsr4 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
| finbench-sf1 | ladybug4j-bolt | finbench/tsr5 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ROUND is not |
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
