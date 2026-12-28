# Run `aws-l4j2-main`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (2dc6e05, codegen interpreted)', 'ladybug4j-eager': '0.1.0 (2dc6e05, codegen eager)', 'ladybug4j-bolt': '0.1.0 (2dc6e05)'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| b1 | 20.1 ? | 22.5 ? | 20.6 ? |
| b2 | 57.0 ? | 59.5 ? | 57.0 ? |
| b3 | 10.6 ? | 11.6 ? | 10.0 ? |
| b4 | 65.6 ? | 44.6 ? | 44.1 ? |
| b5 | 8.3 ? | 7.0 ? | 7.8 ? |
| b6 | 2.7 ? | 2.3 ? | 2.3 ? |
| b7 | 16.4 ? | 15.1 ? | 15.0 ? |
| b8 | 18.2 ? | 17.3 ? | 17.2 ? |
| b9 | 21.4 ? | 21.2 ? | 20.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/degrees

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| d1 | 6.3 ? | 6.9 ? | 6.5 ? |
| d2 | 8.0 ? | 10.3 ? | 8.7 ? |
| d3 | 87.1 ? | 95.1 ? | 93.9 ? |
| d4 | 36.5 ? | 39.5 ? | 39.2 ? |
| d5 | 12.0 ? | 11.1 ? | 11.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/extend

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| e1 | 2.8 ? | 2.9 ? | 3.1 ? |
| e2 | 2.7 ? | 2.1 ? | 2.1 ? |
| e3 | 2.2 ? | 2.5 ? | 2.7 ? |
| e4 | 1.7 ? | 1.7 ? | 2.4 ? |
| e5 | 12.4 ? | 13.0 ? | 13.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/fanout

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| f1 | 9.7 ? | 8.6 ? | 8.5 ? |
| f2 | 3.0 ? | 2.3 ? | 2.3 ? |
| f3 | 12.8 ? | 11.9 ? | 12.0 ? |
| f4 | 2.5 ? | 2.4 ? | 2.7 ? |
| f5 | 3.5 ? | 3.7 ? | 3.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/histogram

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| h1 | 3.0 ? | 3.1 ? | 3.3 ? |
| h2 | 7.9 ? | 5.7 ? | 5.8 ? |
| h3 | 3.4 ? | 3.2 ? | 3.4 ? |
| h4 | 2.7 ? | 2.4 ? | 2.4 ? |
| h5 | 3.4 ? | 3.0 ? | 3.2 ? |
| h6 | 3.3 ? | 4.9 ? | 3.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/math

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| m1 | 2.8 ? | 1.8 ? | 2.6 ? |
| m2 | 17.3 ? | 16.7 ? | 17.3 ? |
| m3 | 9.8 ? | 9.2 ? | 11.1 ? |
| m4 | 20.9 ? | 15.9 ? | 18.8 ? |
| m7 | 5.0 ? | 4.1 ? | 4.2 ? |
| m8 | 32.7 ? | 4.0 ? | 5.3 ? |
| m9 | 8.0 ? | 5.9 ? | 6.2 ? |
| m10 | 7.9 ? | 7.3 ? | 9.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/sparse

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| p1 | 3.5 ? | 3.5 ? | 3.6 ? |
| p2 | 1.7 ? | 1.7 ? | 1.7 ? |
| p3 | 1.1 ? | 1.1 ? | 1.0 ? |
| p4 | 0.9 ? | 0.8 ? | 0.8 ? |
| p5 | 2.3 ? | 2.2 ? | 2.4 ? |
| p6 | 1.1 ? | 1.0 ? | 1.0 ? |
| p7 | 0.9 ? | 0.8 ? | 0.9 ? |
| p8 | 0.8 ? | 0.8 ? | 0.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/strings

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| s1 | 6.0 ? | 6.7 ? | 6.1 ? |
| s2 | 9.1 ? | 8.0 ? | 8.8 ? |
| s3 | 41.5 ? | 44.8 ? | 46.4 ? |
| s4 | 9.9 ? | 11.3 ? | 15.9 ? |
| s5 | 4.9 ? | 4.8 ? | 4.8 ? |
| s6 | 6.6 ? | 3.9 ? | 11.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — custom/triangles

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| t1 | 11.9 ? | 11.8 ? | 12.1 ? |
| t2 | 12.3 ? | 13.4 ? | 12.5 ? |
| t3 | 19.9 ? | 19.0 ? | 23.3 ? |
| t4 | 4.7 ? | 4.6 ? | 4.6 ? |
| t5 | 23.4 ? | 22.8 ? | 25.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf0.1 — snb-interactive

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| ic1 | 16.0 ? | 16.2 ? | 11.3 ? |
| ic2 | 11.9 ? | 11.1 ? | 11.2 ? |
| ic3 | 399.6 ? | 400.5 ? | 434.8 ? |
| ic4 | 34.7 ? | 36.1 ? | 35.3 ? |
| ic5 | 1.49s ? | 1.53s ? | 1.47s ? |
| ic6 | 364.1 ? | 356.2 ? | 351.3 ? |
| ic7 | 1.40s ? | 1.81s ? | 1.83s ? |
| ic8 | 3.7 ? | 3.6 ? | 3.7 ? |
| ic9 | 56.7 ? | 55.2 ? | 54.9 ? |
| is1 | 0.5 ? | 0.5 ? | 0.6 ? |
| is2 | 626.6 ? | 625.4 ? | 630.6 ? |
| is3 | 1.1 ? | 1.1 ? | 1.5 ? |
| is4 | 0.3 ? | 0.3 ? | 0.4 ? |
| is5 | 0.4 ? | 0.5 ? | 0.6 ? |
| is6 | 1.6 ? | 1.5 ? | 1.4 ? |
| is7 | 1.8 ? | 1.8 ? | 1.8 ? |
| ic10 | 60.7 ? | 57.0 ? | 63.5 ? |
| ic11 | 3.3 ? | 3.1 ? | 3.0 ? |
| ic12 | 256.2 ? | 257.1 ? | 1.03s ? |
| ic13 | 0.9 ? | 0.9 ? | 0.8 ? |
| ic14 | 135.8 ? | 134.8 ? | 131.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## finbench-sf0.1 — custom/math

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| m5 | 47.8 ? | 51.6 ? | 41.8 ? |
| m6 | 32.8 ? | 32.2 ? | 31.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## finbench-sf0.1 — finbench

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| tcr1 | 8.6 ? | 19.8 ? | 18.1 ? |
| tcr2 | 2.8 ? | 2.8 ? | 2.6 ? |
| tcr3 | 0.8 ? | 1.3 ? | 1.2 ? |
| tcr4 | 2.1 ? | 2.1 ? | 2.6 ? |
| tcr5 | 4.3 ? | 4.4 ? | 2.8 ? |
| tcr6 | 12.8 ? | 3.4 ? | 3.3 ? |
| tcr7 | 1.4 ? | 1.0 ? | 0.9 ? |
| tcr8 | 6.1 ? | 4.9 ? | 4.9 ? |
| tcr9 | 2.0 ? | 1.3 ? | 1.1 ? |
| tsr1 | 1.6 ? | 1.6 ? | 2.3 ? |
| tsr2 | 1.1 ? | 1.1 ? | 0.7 ? |
| tsr3 | 1.2 ? | 1.2 ? | 0.8 ? |
| tsr4 | 0.6 ? | 1.0 ? | 0.6 ? |
| tsr5 | 0.6 ? | 0.9 ? | 0.6 ? |
| tsr6 | 0.6 ? | 0.7 ? | 0.6 ? |
| tcr10 | 2.0 ? | 3.8 ? | 3.3 ? |
| tcr11 | 6.7 ? | 5.9 ? | 6.8 ? |
| tcr12 | 1.2 ? | 1.0 ? | 1.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/boolean

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| b1 | 37.2 ? | 38.2 ? | 36.2 ? |
| b2 | 489.5 ? | 478.7 ? | 487.4 ? |
| b3 | 53.5 ? | 58.5 ? | 52.6 ? |
| b4 | 279.6 ? | 253.9 ? | 258.8 ? |
| b5 | 40.1 ? | 39.7 ? | 42.7 ? |
| b6 | 8.7 ? | 9.5 ? | 7.9 ? |
| b7 | 107.0 ? | 107.7 ? | 110.5 ? |
| b8 | 130.7 ? | 124.3 ? | 126.9 ? |
| b9 | 158.5 ? | 160.2 ? | 162.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/degrees

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| d1 | 18.8 ? | 15.7 ? | 16.0 ? |
| d2 | 32.1 ? | 35.0 ? | 35.3 ? |
| d3 | 446.0 ? | 510.6 ? | 536.2 ? |
| d4 | 1.38s ? | 1.37s ? | 1.40s ? |
| d5 | 44.1 ? | 46.1 ? | 42.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/extend

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| e1 | 1.5 ? | 1.4 ? | 1.8 ? |
| e2 | 2.3 ? | 2.8 ? | 2.7 ? |
| e3 | 5.8 ? | 6.3 ? | 6.7 ? |
| e4 | 2.2 ? | 2.2 ? | 3.4 ? |
| e5 | 49.5 ? | 50.2 ? | 52.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/fanout

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| f1 | 59.4 ? | 65.4 ? | 59.3 ? |
| f2 | 35.9 ? | 20.9 ? | 18.9 ? |
| f3 | 95.0 ? | 78.5 ? | 79.6 ? |
| f4 | 13.6 ? | 13.8 ? | 14.0 ? |
| f5 | 14.2 ? | 14.3 ? | 14.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/histogram

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| h1 | 34.3 ? | 34.2 ? | 35.1 ? |
| h2 | 110.0 ? | 52.6 ? | 57.6 ? |
| h3 | 32.9 ? | 20.3 ? | 22.2 ? |
| h4 | 31.0 ? | 18.1 ? | 19.7 ? |
| h5 | 12.0 ? | 12.6 ? | 13.2 ? |
| h6 | 17.4 ? | 18.0 ? | 16.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/math

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| m1 | 12.7 ? | 7.6 ? | 8.4 ? |
| m2 | 115.8 ? | 113.6 ? | 132.5 ? |
| m3 | 67.9 ? | 59.3 ? | 56.9 ? |
| m4 | 189.4 ? | 118.1 ? | 117.0 ? |
| m7 | 38.7 ? | 28.2 ? | 28.8 ? |
| m8 | 363.4 ? | 34.3 ? | 34.5 ? |
| m9 | 50.8 ? | 35.4 ? | 36.1 ? |
| m10 | 40.8 ? | 45.1 ? | 48.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/sparse

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| p1 | 16.7 ? | 16.7 ? | 17.2 ? |
| p2 | 6.6 ? | 6.2 ? | 6.4 ? |
| p3 | 4.7 ? | 4.4 ? | 4.5 ? |
| p4 | 4.2 ? | 3.9 ? | 4.0 ? |
| p5 | 21.2 ? | 20.0 ? | 20.4 ? |
| p6 | 5.4 ? | 4.9 ? | 4.7 ? |
| p7 | 2.3 ? | 2.0 ? | 2.2 ? |
| p8 | 2.0 ? | 1.8 ? | 1.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/strings

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| s1 | 29.6 ? | 30.7 ? | 30.0 ? |
| s2 | 62.7 ? | 64.0 ? | 64.8 ? |
| s3 | 1.36s ? | 1.50s ? | 1.51s ? |
| s4 | 10.6 ? | 11.9 ? | 17.2 ? |
| s5 | 30.4 ? | 28.8 ? | 27.7 ? |
| s6 | 13.3 ? | 15.1 ? | 15.0 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — custom/triangles

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| t1 | 107.6 ? | 107.4 ? | 114.0 ? |
| t2 | 102.5 ? | 107.0 ? | 114.7 ? |
| t3 | 370.0 ? | 381.5 ? | 384.1 ? |
| t4 | 20.0 ? | 18.8 ? | 19.9 ? |
| t5 | 249.6 ? | 253.9 ? | 254.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — snb-interactive

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| ic1 | 25.7 ? | 23.2 ? | 24.7 ? |
| ic2 | 31.9 ? | 32.1 ? | 32.2 ? |
| ic3 | 9.29s ? | 9.54s ? | 9.86s ? |
| ic4 | 32.3 ? | 31.8 ? | 30.9 ? |
| ic5 | 14.22s ? | 14.28s ? | 13.04s ? |
| ic6 | 3.96s ? | 3.88s ? | 3.79s ? |
| ic7 | 30.10s ? | 30.54s ? | 29.46s ? |
| ic8 | 9.8 ? | 9.9 ? | 10.0 ? |
| ic9 | 365.0 ? | 355.8 ? | 351.7 ? |
| is1 | 0.6 ? | 0.6 ? | 0.6 ? |
| is2 | 6.36s ? | 6.38s ? | 6.63s ? |
| is3 | 3.3 ? | 3.1 ? | 3.2 ? |
| is4 | 0.3 ? | 0.4 ? | 0.4 ? |
| is5 | 0.5 ? | 0.6 ? | 0.5 ? |
| is6 | 3.3 ? | 3.1 ? | 3.5 ? |
| is7 | 2.1 ? | 2.2 ? | 1.8 ? |
| ic10 | 150.9 ? | 152.4 ? | 153.3 ? |
| ic11 | 7.3 ? | 7.6 ? | 7.4 ? |
| ic12 | 1.32s ? | 1.28s ? | 4.63s ? |
| ic13 | 0.8 ? | 0.8 ? | 0.7 ? |
| ic14 | 3.90s ? | 4.01s ? | 4.01s ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## finbench-sf1 — custom/math

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| m5 | 70.2 ? | 55.2 ? | 56.5 ? |
| m6 | 46.4 ? | 43.1 ? | 40.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## finbench-sf1 — finbench

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| tcr1 | 5.6 ? | 6.4 ? | 8.3 ? |
| tcr2 | 2.9 ? | 3.4 ? | 3.4 ? |
| tcr3 | 0.9 ? | 1.2 ? | 0.9 ? |
| tcr4 | 4.5 ? | 4.5 ? | 4.3 ? |
| tcr5 | 5.9 ? | 6.1 ? | 7.3 ? |
| tcr6 | 2.3 ? | 2.1 ? | 2.3 ? |
| tcr7 | 0.9 ? | 0.9 ? | 1.2 ? |
| tcr8 | 8.2 ? | 8.2 ? | 8.9 ? |
| tcr9 | 1.2 ? | 1.3 ? | 1.7 ? |
| tsr1 | 1.4 ? | 1.3 ? | 1.3 ? |
| tsr2 | 1.1 ? | 1.1 ? | 1.0 ? |
| tsr3 | 1.3 ? | 1.4 ? | 1.3 ? |
| tsr4 | 0.7 ? | 0.7 ? | 0.8 ? |
| tsr5 | 0.7 ? | 0.6 ? | 0.8 ? |
| tsr6 | 1.0 ? | 0.9 ? | 1.1 ? |
| tcr10 | 2.4 ? | 2.5 ? | 2.7 ? |
| tcr11 | 2.2 ? | 2.1 ? | 2.0 ? |
| tcr12 | 1.2 ? | 1.2 ? | 1.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

