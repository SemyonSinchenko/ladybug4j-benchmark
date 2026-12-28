# Run `aws-main-try1`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| b1 | 48.1 | 8.8 | 5.2 | 5.9 | 93.5 |
| b2 | 215.9 | 117.5 | 35.0 | 22.8 | 493.1 |
| b3 | 103.3 | 18.9 | 6.8 | 10.4 | 227.4 |
| b4 | 183.0 | 12.9 | 26.9 | 11.7 | 563.9 |
| b5 | 17.2 | 16.8 | 9.4 | 12.6 | 121.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 3.80× (5) | 6.39× (5) | 6.98× (5) | 0.34× (5) |

## snb-sf0.1 — custom/degrees

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| d1 | 7.7 | 6.5 | 3.6 | 12.3 | 33.2 |
| d2 | 53.9 | 10.9 | 9.1 | 5.7 | 18.0 |
| d3 | 176.4 | 68.5 | 12.2 | 32.2 | 2.31s |
| d4 | 165.6 | 331.5 | 36.2 | 226.2 | 139.4 |
| d5 | 102.2 | 20.1 | 4.8 | 54.9 | 436.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 2.08× (5) | 7.08× (5) | 2.13× (5) | 0.43× (5) |

## snb-sf0.1 — custom/extend

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| e1 | 1.4 | 1.8 | 3.1 | 4.1 | 0.3 |
| e2 | 2.1 | 1.7 | 4.6 | 3.1 | 0.6 |
| e3 | 2.8 | 2.8 | 6.7 | 5.1 | 5.2 |
| e4 | 1.0 | 1.6 | 14.3 | 2.5 | 0.2 |
| e5 | 6.5 | 8.2 | 6.0 | 6.2 | 1.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.86× (5) | 0.37× (5) | 0.56× (5) | 2.84× (5) |

## snb-sf0.1 — custom/fanout

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| f1 | 111.0 | 23.0 | 15.3 | 17.7 | 25.3 |
| f2 | 87.6 | 12.4 | 9.8 | 14.8 | 8.2 |
| f3 | 54.5 | 8.4 | 17.4 | 10.2 | 15.4 |
| f4 | 11.3 | 5.9 | 10.3 | 5.1 | 4.2 |
| f5 | 9.9 | 3.0 | 5.7 | 3.3 | 3.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 4.25× (5) | 3.30× (5) | 4.21× (5) | 4.18× (5) |

## snb-sf0.1 — custom/histogram

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| h1 | 27.6 | 24.9 | 4.3 | 9.2 | 60.7 |
| h2 | 189.2 | 88.3 | 8.7 | 24.7 | 13.9 |
| h3 | 201.9 | 15.1 | 10.1 | 15.8 | 19.3 |
| h4 | 290.6 | 11.0 | 10.7 | 14.7 | 2.14s |
| h5 | 36.4 | 13.7 | 7.0 | 9.7 | 11.4 |
| h6 | 47.7 | 8.7 | 6.6 | 6.3 | 8.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 4.80× (6) | 11.94× (6) | 7.42× (6) | 2.32× (6) |

## snb-sf0.1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| m1 | 110.4 | 2.9 | 5.1 | 6.1 | 404.3 |
| m2 | 181.7 | 25.9 | 15.5 | 12.1 | 682.3 |
| m3 | 150.2 | 18.1 | 23.1 | error | 449.9 |
| m4 | 114.4 | 15.2 | 18.9 | 10.0 | 419.3 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 11.39× (4) | 9.98× (4) | 14.63× (3) | 0.29× (4) |

## snb-sf0.1 — custom/sparse

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| p1 | 98.0 | 5.7 | 7.9 | 8.9 | 21.4 |
| p2 | 62.5 | 2.5 | 6.3 | 5.8 | 17.1 |
| p3 | 57.5 | 2.0 | 5.6 | 5.3 | 16.2 |
| p4 | 56.5 | 1.9 | 5.1 | 5.1 | 16.2 |
| p5 | 801.7 | 11.8 | 7.9 | 18.3 | 8.76s |
| p6 | 768.0 | 4.3 | 6.5 | 13.7 | 7.11s |
| p7 | 766.6 | 2.5 | 6.1 | 12.9 | 6.90s |
| p8 | 762.5 | 2.2 | 5.9 | 13.0 | 6.86s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 68.54× (8) | 35.91× (8) | 24.26× (8) | 0.63× (8) |

## snb-sf0.1 — custom/strings

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| s1 | 267.7 | 12.3 | 20.3 | error | 109.3 |
| s2 | 300.9 | 14.5 | 25.7 | error | 18.0 |
| s3 | 141.8 | 38.6 | 20.8 | 251.4 | 13.65s |
| s4 | 10.9 | 3.7 | 8.0 | 8.3 | 9.0 |
| s5 | 45.1 | ~~10.8~~ ✗ | 8.1 | 9.6 | 116.8 |
| s6 | 6.8 | 3.8 | 3.7 | error | 69.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 6.16× (5) | 4.96× (6) | 1.52× (3) | 0.52× (6) |

## snb-sf0.1 — custom/triangles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| t1 | 437.0 | 29.6 | 14.1 | 32.0 | 2.6 |
| t2 | 801.9 | 72.2 | 16.2 | 80.9 | 5.0 |
| t3 | 106.6 | 133.5 | 17.4 | 32.7 | 5.1 |
| t4 | 430.1 | 8.9 | 38.9 | 23.0 | 1.8 |
| t5 | 1.15s | 51.5 | 36.4 | 9.3 | 78.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 10.71× (5) | 20.08× (5) | 15.89× (5) | 72.21× (5) |

## snb-sf0.1 — snb-interactive

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| ic1 | 2.6 | 13.2 | 15.2 | 53.8 | 2.1 |
| ic2 | 33.7 | 7.6 | 10.5 | 20.9 | 71.8 |
| ic3 | 149.5 | 51.8 | 21.3 | 89.0 | 456.8 |
| ic4 | 35.6 | 9.6 | 9.2 | 40.4 | 73.2 |
| ic5 | 418.8 | 88.7 | 20.0 | 58.7 | 661.8 |
| ic6 | 104.2 | 21.4 | 7.4 | 17.5 | 497.5 |
| ic7 | 7.2 | 36.5 | 13.0 | 35.6 | 8.5 |
| ic8 | 2.1 | 2.8 | 8.4 | 8.1 | 2.9 |
| ic9 | 134.2 | 51.4 | 21.0 | 28.4 | 357.1 |
| is1 | 0.4 | 0.7 | 1.3 | 2.4 | 0.1 |
| is2 | 1.3 | 12.8 | 15.1 | 20.0 | 1.6 |
| is3 | 2.5 | 1.1 | 2.0 | 2.4 | 1.0 |
| is4 | 0.4 | 12.2 | 1.8 | 3.3 | 0.0 |
| is5 | 0.4 | 1.5 | 1.3 | 3.3 | 0.1 |
| is6 | 0.4 | 9.9 | 7.7 | 5.7 | 0.1 |
| is7 | 0.6 | 3.5 | 8.7 | 6.8 | 1.1 |
| ic10 | 32.5 | 37.4 | 13.0 | 49.2 | 181.4 |
| ic11 | 5.1 | 4.2 | 5.3 | 15.9 | 18.0 |
| ic12 | 142.1 | 39.2 | 18.3 | 1.91s | 290.8 |
| ic13 | 0.6 | 0.9 | 11.6 | 2.3 | 0.1 |
| ic14 | 52.1 | 14.5 | 197.0 | 124.8 | 115.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (21) | 0.79× (21) | 0.80× (21) | 0.39× (21) | 1.02× (21) |

## finbench-sf0.1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| m5 | 103.6 | 6.4 | 6.7 | 5.9 | 127.6 |
| m6 | n/i | 4.9 | 6.0 | n/i | n/i |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 16.19× (1) | 15.57× (1) | 17.69× (1) | 0.81× (1) |

## finbench-sf0.1 — finbench

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| tcr1 | 1.9 | 5.3 | 3.7 | 28.8 | 0.4 |
| tcr2 | 1.1 | 7.3 | 4.6 | 35.3 | 455.1 |
| tcr3 | 1.1 | 2.0 | 3.2 | error | 0.0 |
| tcr4 | 0.8 | 4.2 | 3.1 | 20.2 | 0.1 |
| tcr5 | 0.8 | 5.3 | 3.8 | 41.6 | 1.1 |
| tcr6 | 1.0 | 1.7 | 2.7 | 7.2 | 0.2 |
| tcr7 | 0.9 | 2.4 | 2.6 | 14.2 | 0.1 |
| tcr8 | 0.7 | 8.3 | 5.0 | 26.3 | 0.5 |
| tcr9 | 0.8 | 5.1 | 3.3 | 33.3 | 0.2 |
| tsr1 | 0.7 | 0.7 | 0.6 | 1.4 | 0.0 |
| tsr2 | 2.9 | 2.6 | 2.5 | 15.6 | 0.5 |
| tsr3 | 1.0 | 2.9 | 2.1 | 14.9 | 0.5 |
| tsr4 | 2.9 | 1.0 | 1.3 | 4.5 | 0.4 |
| tsr5 | 0.8 | 1.0 | 1.4 | 4.4 | 0.4 |
| tsr6 | 0.7 | 0.9 | 2.9 | 4.5 | 0.4 |
| tcr10 | 2.0 | 4.3 | 3.3 | 38.9 | 0.2 |
| tcr11 | 1.3 | 3.7 | 2.7 | 8.0 | 0.2 |
| tcr12 | 1.1 | 1.1 | 3.7 | 3.9 | 0.1 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (18) | 0.44× (18) | 0.42× (18) | 0.09× (17) | 3.46× (18) |

## snb-sf1 — custom/boolean

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| b1 | 534.4 | 17.4 | 13.9 | 17.3 | 1.19s |
| b2 | 3.51s | 437.3 | 82.4 | 140.4 | 8.49s |
| b3 | 1.72s | 46.5 | 19.7 | 24.0 | 2.90s |
| b4 | 1.24s | 43.3 | 51.9 | 45.9 | 4.34s |
| b5 | 110.2 | 74.0 | 16.6 | 53.4 | 2.30s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 13.12× (5) | 29.57× (5) | 19.85× (5) | 0.27× (5) |

## snb-sf1 — custom/degrees

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| d1 | 61.1 | 10.8 | 6.6 | 39.5 | 350.0 |
| d2 | 957.9 | 54.6 | 20.8 | 15.3 | 212.5 |
| d3 | 1.89s | 481.9 | 27.0 | 182.5 | error |
| d4 | 8.57s | 4.17s | 772.3 | 4.71s | error |
| d5 | 1.37s | 42.6 | 7.0 | 212.2 | 5.47s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 7.63× (5) | 36.53× (5) | 6.52× (5) | 0.58× (3) |

## snb-sf1 — custom/extend

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| e1 | 1.4 | 1.9 | 4.7 | 4.9 | 0.3 |
| e2 | 4.0 | 2.1 | 5.6 | 4.1 | 1.8 |
| e3 | 6.9 | 4.6 | 9.3 | 6.1 | 20.2 |
| e4 | 1.0 | 1.7 | 15.3 | 5.1 | 0.2 |
| e5 | 34.3 | 50.8 | 10.1 | 11.1 | 16.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.96× (5) | 0.51× (5) | 0.71× (5) | 2.06× (5) |

## snb-sf1 — custom/fanout

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| f1 | 1.13s | 205.3 | 36.9 | 108.1 | 190.4 |
| f2 | 2.31s | 42.7 | 126.2 | 246.0 | 160.9 |
| f3 | 758.1 | 58.5 | 117.4 | 97.7 | 248.9 |
| f4 | 130.9 | 19.9 | 72.8 | 33.1 | 140.1 |
| f5 | 52.3 | 10.2 | 18.2 | 7.4 | 21.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 10.54× (5) | 7.16× (5) | 7.34× (5) | 3.59× (5) |

## snb-sf1 — custom/histogram

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| h1 | 910.9 | 115.3 | 7.6 | 21.2 | 1.56s |
| h2 | 4.96s | 748.4 | 73.8 | 414.2 | 357.9 |
| h3 | 5.35s | 43.8 | 140.6 | 262.1 | 450.8 |
| h4 | 7.73s | 26.8 | 162.4 | 231.0 | 66.13s |
| h5 | 734.5 | 45.9 | 59.8 | 18.1 | 238.2 |
| h6 | 541.1 | 25.9 | 23.9 | 27.2 | 46.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 29.21× (6) | 39.91× (6) | 25.64× (6) | 2.72× (6) |

## snb-sf1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| m1 | 1.14s | 6.7 | 11.6 | 22.8 | 4.42s |
| m2 | 1.79s | 220.7 | 30.8 | 26.2 | 7.96s |
| m3 | 1.65s | 132.6 | 29.5 | error | 7.34s |
| m4 | 1.33s | 158.4 | 40.1 | 77.7 | 5.27s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 19.49× (4) | 57.00× (4) | 38.85× (3) | 0.24× (4) |

## snb-sf1 — custom/sparse

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| p1 | 2.10s | 80.7 | 22.6 | 55.4 | 97.0 |
| p2 | 1.07s | 25.0 | 10.5 | 16.7 | 94.4 |
| p3 | 960.3 | 16.8 | 9.4 | 13.1 | 89.1 |
| p4 | 952.1 | 15.0 | 9.2 | 12.0 | 84.7 |
| p5 | 17.92s | 48.4 | 20.8 | 396.8 | timeout |
| p6 | 17.11s | 15.6 | 10.9 | 206.8 | 251.05s |
| p7 | 16.89s | 5.8 | 9.8 | 186.8 | 243.11s |
| p8 | 16.92s | 4.4 | 9.5 | 180.3 | 240.98s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 255.94× (8) | 378.05× (8) | 67.83× (8) | 1.39× (7) |

## snb-sf1 — custom/strings

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| s1 | 3.06s | 52.5 | 43.0 | error | 2.12s |
| s2 | 3.22s | 55.0 | 27.9 | error | 237.0 |
| s3 | 3.88s | 374.8 | 38.5 | 2.08s | timeout |
| s4 | 40.6 | 3.9 | 11.7 | 10.6 | 6.72s |
| s5 | 460.3 | ~~42.8~~ ✗ | 9.0 | 71.8 | 1.27s |
| s6 | 83.7 | 9.1 | 8.0 | error | 878.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 20.23× (5) | 33.99× (6) | 3.58× (3) | 0.33× (5) |

## snb-sf1 — custom/triangles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| t1 | 15.42s | 537.8 | 311.1 | 557.1 | 34.9 |
| t2 | 30.38s | 802.5 | 229.9 | 2.04s | 72.1 |
| t3 | 2.19s | 822.0 | 48.0 | 591.1 | 109.4 |
| t4 | 9.31s | 21.5 | 1.26s | 127.0 | 31.7 |
| t5 | 8.94s | 522.7 | 120.7 | 76.5 | 246.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 29.26× (5) | 43.89× (5) | 26.51× (5) | 131.75× (5) |

## snb-sf1 — snb-interactive

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| ic1 | 15.2 | 25.3 | 20.1 | 63.2 | 13.4 |
| ic2 | 157.0 | 27.0 | 19.9 | 186.0 | 410.7 |
| ic3 | 1.50s | 327.6 | 43.2 | 245.8 | 4.95s |
| ic4 | 186.5 | 31.8 | 15.7 | 160.1 | 490.1 |
| ic5 | 10.24s | 682.3 | 45.9 | 233.4 | 8.28s |
| ic6 | 1.07s | 80.8 | 11.5 | 90.8 | 4.67s |
| ic7 | 40.1 | 270.0 | 21.6 | 86.0 | 44.8 |
| ic8 | 6.3 | 7.0 | 12.0 | 14.8 | 18.1 |
| ic9 | 1.34s | 306.9 | 34.8 | 266.2 | 3.83s |
| is1 | 0.4 | 0.7 | 1.4 | 2.5 | 0.1 |
| is2 | 2.9 | 7.8 | 28.3 | 48.3 | 6.0 |
| is3 | 10.7 | 2.9 | 2.3 | 2.8 | 2.7 |
| is4 | 0.4 | 42.0 | 1.9 | 9.5 | 0.0 |
| is5 | 0.4 | 4.2 | 1.3 | 7.7 | 0.1 |
| is6 | 0.4 | 79.7 | 15.7 | 11.0 | 0.1 |
| is7 | 0.6 | 5.3 | 11.8 | 11.3 | 2.9 |
| ic10 | 331.7 | 159.5 | 17.6 | 97.3 | 4.21s |
| ic11 | 31.2 | 9.7 | 6.6 | 42.8 | 108.6 |
| ic12 | 1.03s | 116.3 | 40.0 | 9.83s | 1.30s |
| ic13 | 0.6 | 1.4 | 35.1 | 2.5 | 0.2 |
| ic14 | 821.4 | 71.7 | 5.88s | 263.3 | 2.29s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (21) | 1.01× (21) | 1.76× (21) | 0.61× (21) | 0.89× (21) |

## finbench-sf1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| m5 | 934.2 | ~~12.4~~ ✗ | ~~32.6~~ ✗ | 13.6 | 1.40s |
| m6 | n/i | 10.9 | 33.0 | n/i | n/i |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | – | – | 68.64× (1) | 0.67× (1) |

## finbench-sf1 — finbench

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| tcr1 | 1.9 | 6.3 | 4.1 | 31.6 | 0.6 |
| tcr2 | 1.1 | 8.1 | 5.3 | 38.8 | 6.35s |
| tcr3 | 1.0 | 2.0 | 4.2 | error | 0.0 |
| tcr4 | 0.8 | 5.8 | 3.8 | 19.1 | 0.1 |
| tcr5 | 1.0 | 6.9 | 4.7 | 47.0 | 2.0 |
| tcr6 | 0.8 | 1.8 | 2.7 | 7.4 | 0.2 |
| tcr7 | 0.9 | 2.4 | 3.1 | 14.9 | 0.1 |
| tcr8 | 0.7 | 8.4 | 6.1 | 40.0 | 0.5 |
| tcr9 | 0.8 | 5.0 | 3.7 | 33.3 | 0.2 |
| tsr1 | 0.7 | 0.7 | 0.7 | 1.7 | 0.0 |
| tsr2 | 2.2 | 2.6 | 3.0 | 16.8 | 0.7 |
| tsr3 | 1.3 | 3.0 | 2.6 | 17.1 | 1.1 |
| tsr4 | 5.0 | 1.2 | 1.5 | 4.4 | 0.6 |
| tsr5 | 1.1 | 1.2 | 1.9 | 5.2 | 0.8 |
| tsr6 | 1.1 | 1.4 | 3.7 | 5.3 | 1.4 |
| tcr10 | 1.9 | 4.6 | 3.5 | 39.8 | 0.2 |
| tcr11 | 1.4 | 3.2 | 2.8 | 9.5 | 0.2 |
| tcr12 | 1.1 | 1.1 | 4.2 | 4.1 | 0.1 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (18) | 0.42× (18) | 0.38× (18) | 0.09× (17) | 2.50× (18) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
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
| finbench-sf1 | ladybug | custom/math/m5 | ok | mismatch vs neo4j-community: b0: row 0: (214064, 4995503.08, 31685313100.0, 200260.218) vs (214063, 4995503.08, 31685207100.0, 200259.218) |
| finbench-sf1 | duckpgq | custom/math/m5 | ok | mismatch vs neo4j-community: b0: row 0: (214064, 4995503.08, 31685313100.0, 200260.218) vs (214063, 4995503.08, 31685207100.0, 200259.218) |
| finbench-sf1 | lance-csr | finbench/tcr3 | error | NotImplementedError: Unsupported Cypher feature: OPTIONAL MATCH as the first clause |
