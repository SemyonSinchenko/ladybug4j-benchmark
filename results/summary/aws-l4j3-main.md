# Run `aws-l4j3-main`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (86912b8, codegen interpreted)', 'ladybug4j-eager': '0.1.0 (86912b8, codegen eager)', 'ladybug4j-bolt': '0.1.0 (86912b8)'}
- Git: {'sha': '3e038b2500adda1a499e0c48b19bf91ba1deb17e', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| b1 | 22.3 ? | 21.7 ? | 20.5 ? |
| b2 | 55.8 ? | 55.8 ? | 56.1 ? |
| b3 | 11.2 ? | 10.7 ? | 10.4 ? |
| b4 | 67.0 ? | 46.3 ? | 60.9 ? |
| b5 | 7.1 ? | 6.5 ? | 6.1 ? |
| b6 | 2.8 ? | 2.2 ? | 2.6 ? |
| b7 | 12.9 ? | 13.7 ? | 11.8 ? |
| b8 | 16.2 ? | 14.6 ? | 12.6 ? |
| b9 | 20.0 ? | 16.6 ? | 12.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/cycles

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| c1 | 905.8 ? | 907.8 ? | 923.0 ? |
| c2 | 141.1 ? | 142.1 ? | 142.3 ? |
| c3 | 190.7 ? | 178.4 ? | 180.2 ? |
| c4 | 103.4 ? | 100.6 ? | 100.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/degrees

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| d1 | 6.3 ? | 12.0 ? | 6.6 ? |
| d2 | 7.7 ? | 8.1 ? | 8.3 ? |
| d3 | 83.0 ? | 86.6 ? | 87.0 ? |
| d4 | 32.1 ? | 34.0 ? | 38.5 ? |
| d5 | 10.4 ? | 10.8 ? | 11.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/extend

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| e1 | 2.0 ? | 2.5 ? | 2.9 ? |
| e2 | 3.3 ? | 1.7 ? | 2.0 ? |
| e3 | 2.0 ? | 2.0 ? | 2.0 ? |
| e4 | 1.5 ? | 1.5 ? | 1.6 ? |
| e5 | 12.6 ? | 12.8 ? | 12.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/factorization

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| fz1 | 30.6 ? | 28.1 ? | 28.6 ? |
| fz2 | 175.2 ? | 86.4 ? | 88.5 ? |
| fz3 | 2.1 ? | 1.7 ? | 47.6 ? |
| fz4 | 10.4 ? | 9.8 ? | 9.4 ? |
| fz5 | 5.8 ? | 5.6 ? | 6.0 ? |
| fz6 | 4.3 ? | 3.9 ? | 3.9 ? |
| fz7 | 2.0 ? | 1.8 ? | 1.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/fanout

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| f1 | 8.0 ? | 7.9 ? | 7.9 ? |
| f2 | 3.2 ? | 2.1 ? | 2.3 ? |
| f3 | 13.4 ? | 11.3 ? | 11.7 ? |
| f4 | 2.4 ? | 2.4 ? | 7.0 ? |
| f5 | 3.6 ? | 3.8 ? | 3.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/frontier

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| fr1 | 0.7 ? | 0.8 ? | 0.8 ? |
| fr10 | 1.2 ? | 1.3 ? | 1.3 ? |
| fr100 | 3.0 ? | 3.0 ? | 3.1 ? |
| fr1000 | 9.6 ? | 9.5 ? | 50.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/histogram

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| h1 | 3.0 ? | 2.9 ? | 2.8 ? |
| h2 | 7.7 ? | 5.1 ? | 5.0 ? |
| h3 | 3.3 ? | 2.9 ? | 2.8 ? |
| h4 | 2.6 ? | 2.4 ? | 2.2 ? |
| h5 | 2.8 ? | 3.2 ? | 2.7 ? |
| h6 | 4.2 ? | 2.9 ? | 4.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/math

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| m1 | 2.5 ? | 1.3 ? | 1.5 ? |
| m2 | 16.8 ? | 16.8 ? | 16.6 ? |
| m3 | 9.9 ? | 8.9 ? | 8.4 ? |
| m4 | 22.3 ? | 14.6 ? | 14.5 ? |
| m7 | 4.2 ? | 4.0 ? | 3.5 ? |
| m8 | 33.3 ? | 4.1 ? | 5.3 ? |
| m9 | 8.3 ? | 6.4 ? | 6.2 ? |
| m10 | 7.1 ? | 8.7 ? | 7.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/sparse

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| p1 | 3.6 ? | 3.5 ? | 3.5 ? |
| p2 | 1.7 ? | 1.6 ? | 1.6 ? |
| p3 | 1.4 ? | 1.0 ? | 1.0 ? |
| p4 | 1.1 ? | 0.8 ? | 0.8 ? |
| p5 | 2.3 ? | 2.3 ? | 2.2 ? |
| p6 | 1.0 ? | 1.0 ? | 1.2 ? |
| p7 | 0.9 ? | 0.8 ? | 0.8 ? |
| p8 | 0.8 ? | 0.8 ? | 0.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/strings

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| s1 | 6.2 ? | 6.3 ? | 7.3 ? |
| s2 | 9.8 ? | 10.5 ? | 8.5 ? |
| s3 | 58.1 ? | 64.6 ? | 57.0 ? |
| s4 | 10.3 ? | 9.3 ? | 10.7 ? |
| s5 | 4.9 ? | 4.9 ? | 4.9 ? |
| s6 | 3.9 ? | 11.5 ? | 4.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/triangles

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| t1 | 12.1 ? | 11.9 ? | 11.9 ? |
| t2 | 11.8 ? | 13.0 ? | 12.7 ? |
| t3 | 22.6 ? | 23.4 ? | 23.2 ? |
| t4 | 4.7 ? | 5.1 ? | 4.7 ? |
| t5 | 22.3 ? | 24.7 ? | 22.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — snb-interactive

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| ic1 | 10.4 ? | 11.2 ? | 10.9 ? |
| ic2 | 11.3 ? | 11.1 ? | 10.8 ? |
| ic3 | 70.5 ? | 73.2 ? | 71.0 ? |
| ic4 | 33.6 ? | 35.5 ? | 35.6 ? |
| ic5 | 1.23s ? | 1.26s ? | 1.24s ? |
| ic6 | 299.3 ? | 293.2 ? | 291.0 ? |
| ic7 | 40.0 ? | 41.2 ? | 41.8 ? |
| ic8 | 3.6 ? | 3.6 ? | 3.8 ? |
| ic9 | 51.8 ? | 53.3 ? | 50.4 ? |
| is1 | 0.5 ? | 0.5 ? | 0.5 ? |
| is2 | 3.2 ? | 3.3 ? | 3.0 ? |
| is3 | 1.2 ? | 1.1 ? | 1.5 ? |
| is4 | 0.3 ? | 0.3 ? | 0.4 ? |
| is5 | 0.4 ? | 0.4 ? | 0.5 ? |
| is6 | 1.4 ? | 1.4 ? | 1.4 ? |
| is7 | 1.7 ? | 2.2 ? | 1.8 ? |
| ic10 | 49.4 ? | 50.3 ? | 49.3 ? |
| ic11 | 3.5 ? | 3.4 ? | 3.8 ? |
| ic12 | 65.6 ? | 68.3 ? | error |
| ic13 | 0.6 ? | 0.9 ? | 0.8 ? |
| ic14 | 32.7 ? | 33.8 ? | 32.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## finbench-sf0.1 — custom/math

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| m5 | 39.1 ? | 38.8 ? | 38.9 ? |
| m6 | 29.1 ? | 28.7 ? | 27.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## finbench-sf0.1 — finbench

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| tcr1 | 13.1 ? | 18.4 ? | 13.6 ? |
| tcr2 | 1.9 ? | 2.1 ? | 2.4 ? |
| tcr3 | 0.9 ? | 0.9 ? | 1.2 ? |
| tcr4 | 2.1 ? | 2.4 ? | 2.6 ? |
| tcr5 | 2.5 ? | 3.2 ? | 2.3 ? |
| tcr6 | 4.9 ? | 4.1 ? | 1.3 ? |
| tcr7 | 0.9 ? | 1.5 ? | 0.9 ? |
| tcr8 | 2.0 ? | 3.7 ? | 2.3 ? |
| tcr9 | 1.2 ? | 1.4 ? | 1.0 ? |
| tsr1 | 2.0 ? | 1.6 ? | 1.5 ? |
| tsr2 | 1.2 ? | 1.1 ? | 0.7 ? |
| tsr3 | 1.0 ? | 1.3 ? | 0.9 ? |
| tsr4 | 0.7 ? | 0.7 ? | 0.7 ? |
| tsr5 | 0.6 ? | 0.6 ? | 0.6 ? |
| tsr6 | 0.7 ? | 0.7 ? | 0.6 ? |
| tcr10 | 2.8 ? | 3.8 ? | 3.2 ? |
| tcr11 | 5.5 ? | 6.2 ? | 6.9 ? |
| tcr12 | 0.9 ? | 1.0 ? | 1.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/boolean

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| b1 | 39.9 ? | 33.1 ? | 35.8 ? |
| b2 | 484.2 ? | 484.7 ? | 484.3 ? |
| b3 | 53.5 ? | 48.0 ? | 44.8 ? |
| b4 | 229.5 ? | 253.8 ? | 231.8 ? |
| b5 | 26.5 ? | 27.2 ? | 25.1 ? |
| b6 | 8.2 ? | 8.4 ? | 8.4 ? |
| b7 | 85.6 ? | 88.4 ? | 86.8 ? |
| b8 | 112.1 ? | 95.0 ? | 94.0 ? |
| b9 | 144.6 ? | 84.9 ? | 80.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/cycles

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| c1 | 700.6 ? | 702.7 ? | 678.5 ? |
| c2 | 606.9 ? | 598.4 ? | 607.6 ? |
| c3 | 621.6 ? | 623.4 ? | 610.8 ? |
| c4 | 4.76s ? | 4.77s ? | 4.73s ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/degrees

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| d1 | 17.5 ? | 15.0 ? | 15.1 ? |
| d2 | 32.5 ? | 32.0 ? | 30.7 ? |
| d3 | 411.8 ? | 451.1 ? | 492.4 ? |
| d4 | 1.20s ? | 1.17s ? | 1.17s ? |
| d5 | 41.5 ? | 45.0 ? | 44.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/extend

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| e1 | 1.2 ? | 1.6 ? | 1.3 ? |
| e2 | 2.1 ? | 2.4 ? | 2.3 ? |
| e3 | 4.8 ? | 4.8 ? | 4.8 ? |
| e4 | 2.1 ? | 1.9 ? | 2.0 ? |
| e5 | 49.3 ? | 49.8 ? | 48.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/factorization

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| fz1 | 100.2 ? | 83.2 ? | 86.0 ? |
| fz2 | 1.45s ? | 619.3 ? | 635.5 ? |
| fz3 | 17.1 ? | 3.1 ? | 17.1 ? |
| fz4 | 56.3 ? | 60.2 ? | 59.4 ? |
| fz5 | 52.3 ? | 37.6 ? | 39.3 ? |
| fz6 | 48.4 ? | 31.9 ? | 31.5 ? |
| fz7 | 2.7 ? | 2.4 ? | 2.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/fanout

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| f1 | 64.7 ? | 64.5 ? | 65.2 ? |
| f2 | 39.9 ? | 19.0 ? | 20.2 ? |
| f3 | 102.4 ? | 78.1 ? | 80.5 ? |
| f4 | 13.5 ? | 13.8 ? | 13.3 ? |
| f5 | 14.3 ? | 14.5 ? | 14.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/frontier

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| fr1 | 1.1 ? | 1.1 ? | 1.1 ? |
| fr10 | 2.8 ? | 2.8 ? | 2.8 ? |
| fr100 | 9.3 ? | 9.0 ? | 9.2 ? |
| fr1000 | 27.0 ? | 25.8 ? | 66.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/histogram

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| h1 | 33.6 ? | 34.2 ? | 34.0 ? |
| h2 | 109.9 ? | 52.3 ? | 56.7 ? |
| h3 | 32.8 ? | 20.2 ? | 21.5 ? |
| h4 | 30.1 ? | 17.0 ? | 18.1 ? |
| h5 | 12.9 ? | 12.1 ? | 12.2 ? |
| h6 | 16.1 ? | 16.2 ? | 15.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/math

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| m1 | 13.2 ? | 7.6 ? | 9.1 ? |
| m2 | 116.8 ? | 114.0 ? | 143.9 ? |
| m3 | 67.0 ? | 56.4 ? | 54.1 ? |
| m4 | 187.5 ? | 116.9 ? | 111.9 ? |
| m7 | 39.9 ? | 29.9 ? | 29.4 ? |
| m8 | 367.9 ? | 35.4 ? | 36.3 ? |
| m9 | 50.9 ? | 38.1 ? | 37.2 ? |
| m10 | 42.4 ? | 41.2 ? | 44.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/sparse

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| p1 | 17.0 ? | 16.9 ? | 16.7 ? |
| p2 | 7.0 ? | 6.1 ? | 6.2 ? |
| p3 | 4.8 ? | 4.5 ? | 4.5 ? |
| p4 | 4.2 ? | 3.8 ? | 3.7 ? |
| p5 | 20.7 ? | 20.0 ? | 20.4 ? |
| p6 | 5.5 ? | 4.5 ? | 4.7 ? |
| p7 | 2.3 ? | 2.0 ? | 2.1 ? |
| p8 | 1.8 ? | 1.6 ? | 1.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/strings

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| s1 | 26.4 ? | 29.5 ? | 28.9 ? |
| s2 | 63.3 ? | 65.8 ? | 65.5 ? |
| s3 | 1.42s ? | 1.49s ? | 1.43s ? |
| s4 | 10.2 ? | 10.9 ? | 16.9 ? |
| s5 | 29.0 ? | 27.3 ? | 31.8 ? |
| s6 | 14.2 ? | 16.9 ? | 14.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/triangles

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| t1 | 108.6 ? | 111.9 ? | 112.5 ? |
| t2 | 103.2 ? | 112.1 ? | 110.0 ? |
| t3 | 385.3 ? | 369.0 ? | 346.6 ? |
| t4 | 19.1 ? | 18.9 ? | 18.2 ? |
| t5 | 241.9 ? | 252.3 ? | 246.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — snb-interactive

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| ic1 | 21.4 ? | 20.4 ? | 20.1 ? |
| ic2 | 32.9 ? | 31.8 ? | 32.1 ? |
| ic3 | 524.2 ? | 553.9 ? | 531.4 ? |
| ic4 | 31.0 ? | 31.3 ? | 30.6 ? |
| ic5 | 15.24s ? | 15.85s ? | 14.05s ? |
| ic6 | 3.57s ? | 3.54s ? | 3.61s ? |
| ic7 | 371.2 ? | 378.1 ? | 372.4 ? |
| ic8 | 9.8 ? | 9.7 ? | 9.9 ? |
| ic9 | 335.5 ? | 332.6 ? | 332.5 ? |
| is1 | 0.6 ? | 0.6 ? | 0.6 ? |
| is2 | 14.8 ? | 12.4 ? | 13.4 ? |
| is3 | 2.3 ? | 2.4 ? | 3.2 ? |
| is4 | 0.3 ? | 0.4 ? | 0.4 ? |
| is5 | 0.5 ? | 0.4 ? | 0.6 ? |
| is6 | 3.6 ? | 3.9 ? | 3.3 ? |
| is7 | 2.2 ? | 2.6 ? | 1.8 ? |
| ic10 | 144.2 ? | 152.4 ? | 150.2 ? |
| ic11 | 7.3 ? | 7.4 ? | 7.5 ? |
| ic12 | 276.6 ? | 286.7 ? | error |
| ic13 | 0.7 ? | 0.7 ? | 0.8 ? |
| ic14 | 216.9 ? | 238.1 ? | 226.0 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## finbench-sf1 — custom/math

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| m5 | 67.9 ? | 54.3 ? | 55.3 ? |
| m6 | 47.3 ? | 40.8 ? | 40.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## finbench-sf1 — finbench

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| tcr1 | 5.9 ? | 7.8 ? | 8.4 ? |
| tcr2 | 2.5 ? | 2.8 ? | 2.7 ? |
| tcr3 | 0.8 ? | 0.9 ? | 0.9 ? |
| tcr4 | 4.3 ? | 4.6 ? | 4.3 ? |
| tcr5 | 4.5 ? | 4.6 ? | 5.9 ? |
| tcr6 | 2.1 ? | 2.1 ? | 2.3 ? |
| tcr7 | 0.9 ? | 1.3 ? | 1.2 ? |
| tcr8 | 2.8 ? | 2.8 ? | 4.3 ? |
| tcr9 | 1.2 ? | 1.3 ? | 1.7 ? |
| tsr1 | 1.7 ? | 1.0 ? | 1.3 ? |
| tsr2 | 1.1 ? | 1.1 ? | 1.0 ? |
| tsr3 | 1.4 ? | 1.4 ? | 1.4 ? |
| tsr4 | 0.7 ? | 0.7 ? | 0.9 ? |
| tsr5 | 0.6 ? | 0.7 ? | 0.9 ? |
| tsr6 | 0.9 ? | 0.9 ? | 1.1 ? |
| tcr10 | 1.9 ? | 2.5 ? | 2.7 ? |
| tcr11 | 2.0 ? | 2.3 ? | 3.1 ? |
| tcr12 | 1.1 ? | 1.2 ? | 1.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic12 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic12 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
