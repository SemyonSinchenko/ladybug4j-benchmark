# Run `aws-l4j5-main`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (53a9826, codegen adaptive)', 'ladybug4j-bolt': '0.1.0 (53a9826)'}
- Git: {'sha': '5d57f6eed42e1e8592c70f7461acc979a9eedecc', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| b1 | 21.5 ? | 22.2 ? |
| b2 | 53.2 ? | 54.6 ? |
| b3 | 11.3 ? | 11.2 ? |
| b4 | 28.8 ? | 32.2 ? |
| b5 | 7.1 ? | 6.8 ? |
| b6 | 2.3 ? | 2.7 ? |
| b7 | 13.1 ? | 12.0 ? |
| b8 | 17.6 ? | 16.0 ? |
| b9 | 41.6 ? | 17.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/cycles

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| c1 | 956.7 ? | 933.0 ? |
| c2 | 140.3 ? | 141.1 ? |
| c3 | 183.9 ? | 178.9 ? |
| c4 | 101.7 ? | 100.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/datetime

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| ts1 | 14.0 ? | 13.8 ? |
| ts2 | 9.0 ? | 10.6 ? |
| ts3 | 9.5 ? | 10.2 ? |
| ts4 | 6.4 ? | 6.2 ? |
| ts5 | 6.7 ? | 6.0 ? |
| ts6 | 15.3 ? | error |
| ts7 | 5.8 ? | 6.0 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/degrees

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| d1 | 5.6 ? | 5.2 ? |
| d2 | 8.6 ? | 10.7 ? |
| d3 | 84.1 ? | 84.7 ? |
| d4 | 31.6 ? | 37.6 ? |
| d5 | 10.4 ? | 10.0 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/extend

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| e1 | 2.0 ? | 2.7 ? |
| e2 | 2.7 ? | 2.4 ? |
| e3 | 2.1 ? | 2.0 ? |
| e4 | 1.6 ? | 1.6 ? |
| e5 | 12.8 ? | 12.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/factorization

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| fz1 | 30.5 ? | 30.2 ? |
| fz2 | 106.7 ? | 91.5 ? |
| fz3 | 1.8 ? | 1.8 ? |
| fz4 | 9.1 ? | 9.9 ? |
| fz5 | 5.7 ? | 5.9 ? |
| fz6 | 3.7 ? | 3.9 ? |
| fz7 | 2.0 ? | 1.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/fanout

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| f1 | 7.8 ? | 8.0 ? |
| f2 | 2.3 ? | 2.4 ? |
| f3 | 12.1 ? | 12.1 ? |
| f4 | 2.4 ? | 2.4 ? |
| f5 | 3.6 ? | 3.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/frontier

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| fr1 | 0.8 ? | 0.8 ? |
| fr10 | 1.3 ? | 1.3 ? |
| fr100 | 3.0 ? | 3.0 ? |
| fr1000 | 9.3 ? | 50.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/histogram

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| h1 | 3.0 ? | 2.9 ? |
| h2 | 8.7 ? | 8.5 ? |
| h3 | 3.4 ? | 3.4 ? |
| h4 | 2.9 ? | 2.9 ? |
| h5 | 2.8 ? | 2.7 ? |
| h6 | 3.2 ? | 3.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/math

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| m1 | 34.9 ? | 36.6 ? |
| m2 | 17.7 ? | 16.7 ? |
| m3 | 15.1 ? | 9.8 ? |
| m4 | 17.0 ? | 25.7 ? |
| m7 | 5.8 ? | 5.2 ? |
| m8 | 9.3 ? | 10.6 ? |
| m9 | 15.9 ? | 9.6 ? |
| m10 | 7.8 ? | 6.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/open

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| op1 | 721.7 ? | n/s |
| op2 | 775.6 ? | n/s |
| op3 | 851.3 ? | n/s |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/scan

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| sc1 | 0.5 ? | 0.6 ? |
| sc2 | 10.6 ? | 9.7 ? |
| sc3 | 19.7 ? | 38.0 ? |
| sc4 | 4.6 ? | 5.0 ? |
| sc5 | 2.0 ? | 1.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/sparse

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| p1 | 3.5 ? | 3.7 ? |
| p2 | 1.8 ? | 1.8 ? |
| p3 | 1.1 ? | 1.2 ? |
| p4 | 0.9 ? | 0.9 ? |
| p5 | 2.5 ? | 2.5 ? |
| p6 | 1.2 ? | 1.1 ? |
| p7 | 0.9 ? | 0.9 ? |
| p8 | 0.8 ? | 0.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/strings

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| s1 | 6.1 ? | 6.0 ? |
| s2 | 7.5 ? | 10.5 ? |
| s3 | 41.0 ? | 45.2 ? |
| s4 | 10.2 ? | 17.0 ? |
| s5 | 4.9 ? | 4.9 ? |
| s6 | 7.6 ? | 7.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/triangles

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| t1 | 12.4 ? | 12.0 ? |
| t2 | 12.8 ? | 12.1 ? |
| t3 | 23.6 ? | 19.6 ? |
| t4 | 4.7 ? | 4.9 ? |
| t5 | 23.6 ? | 22.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — snb-interactive

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| ic1 | 15.2 ? | 15.2 ? |
| ic2 | 10.7 ? | 10.8 ? |
| ic3 | 29.0 ? | 28.4 ? |
| ic4 | 34.6 ? | 33.5 ? |
| ic5 | 3.28s ? | 3.32s ? |
| ic6 | 78.9 ? | 86.4 ? |
| ic7 | 19.2 ? | 19.2 ? |
| ic8 | 3.9 ? | 3.7 ? |
| ic9 | 53.2 ? | 54.4 ? |
| is1 | 0.6 ? | 0.6 ? |
| is2 | 3.5 ? | 3.3 ? |
| is3 | 1.1 ? | 1.4 ? |
| is4 | 0.4 ? | 0.4 ? |
| is5 | 0.5 ? | 0.5 ? |
| is6 | 1.5 ? | 1.5 ? |
| is7 | 1.7 ? | 1.6 ? |
| ic10 | 69.9 ? | 70.7 ? |
| ic11 | 3.8 ? | 3.5 ? |
| ic12 | 67.7 ? | error |
| ic13 | 0.8 ? | 0.7 ? |
| ic14 | 34.6 ? | 33.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## finbench-sf0.1 — custom/math

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| m5 | 54.4 ? | 51.6 ? |
| m6 | 29.7 ? | 29.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## finbench-sf0.1 — finbench

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| tcr1 | 4.8 ? | 3.9 ? |
| tcr2 | 11.5 ? | 10.7 ? |
| tcr3 | 0.9 ? | 0.9 ? |
| tcr4 | 4.1 ? | 4.2 ? |
| tcr5 | 3.3 ? | 3.0 ? |
| tcr6 | 2.9 ? | 3.3 ? |
| tcr7 | 1.6 ? | 2.0 ? |
| tcr8 | 2.3 ? | 3.0 ? |
| tcr9 | 5.1 ? | 3.6 ? |
| tsr1 | 2.1 ? | 2.2 ? |
| tsr2 | 2.9 ? | 1.7 ? |
| tsr3 | 1.8 ? | 2.1 ? |
| tsr4 | 0.8 ? | 0.8 ? |
| tsr5 | 0.7 ? | 0.8 ? |
| tsr6 | 0.8 ? | 0.9 ? |
| tcr10 | 3.7 ? | 4.6 ? |
| tcr11 | 8.2 ? | 7.7 ? |
| tcr12 | 1.0 ? | 0.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/boolean

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| b1 | 40.8 ? | 35.0 ? |
| b2 | 487.6 ? | 486.8 ? |
| b3 | 52.9 ? | 52.8 ? |
| b4 | 80.8 ? | 76.6 ? |
| b5 | 29.5 ? | 27.9 ? |
| b6 | 10.1 ? | 8.5 ? |
| b7 | 92.0 ? | 88.8 ? |
| b8 | 137.7 ? | 90.9 ? |
| b9 | 85.1 ? | 84.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/cycles

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| c1 | 660.4 ? | 705.7 ? |
| c2 | 582.5 ? | 597.9 ? |
| c3 | 609.5 ? | 617.3 ? |
| c4 | 4.65s ? | 4.84s ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/datetime

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| ts1 | 95.9 ? | 95.5 ? |
| ts2 | 43.8 ? | 45.4 ? |
| ts3 | 47.5 ? | 44.2 ? |
| ts4 | 30.2 ? | 29.3 ? |
| ts5 | 30.4 ? | 28.1 ? |
| ts6 | 56.9 ? | error |
| ts7 | 28.5 ? | 28.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/degrees

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| d1 | 20.1 ? | 17.2 ? |
| d2 | 31.8 ? | 31.3 ? |
| d3 | 387.6 ? | 394.2 ? |
| d4 | 1.26s ? | 1.20s ? |
| d5 | 43.1 ? | 36.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/extend

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| e1 | 2.2 ? | 1.0 ? |
| e2 | 2.3 ? | 2.3 ? |
| e3 | 4.6 ? | 4.7 ? |
| e4 | 2.3 ? | 2.0 ? |
| e5 | 48.8 ? | 49.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/factorization

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| fz1 | 90.7 ? | 90.3 ? |
| fz2 | 645.3 ? | 659.2 ? |
| fz3 | 13.6 ? | 12.5 ? |
| fz4 | 56.2 ? | 55.5 ? |
| fz5 | 41.4 ? | 35.6 ? |
| fz6 | 30.5 ? | 38.5 ? |
| fz7 | 2.3 ? | 2.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/fanout

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| f1 | 62.9 ? | 63.3 ? |
| f2 | 24.0 ? | 25.2 ? |
| f3 | 82.1 ? | 82.7 ? |
| f4 | 13.4 ? | 13.0 ? |
| f5 | 14.2 ? | 13.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/frontier

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| fr1 | 1.1 ? | 1.1 ? |
| fr10 | 2.9 ? | 2.8 ? |
| fr100 | 9.2 ? | 9.1 ? |
| fr1000 | 26.1 ? | 66.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/histogram

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| h1 | 34.3 ? | 33.9 ? |
| h2 | 57.7 ? | 58.0 ? |
| h3 | 22.0 ? | 23.5 ? |
| h4 | 24.5 ? | 18.8 ? |
| h5 | 13.0 ? | 12.8 ? |
| h6 | 17.2 ? | 17.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/math

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| m1 | 8.4 ? | 9.4 ? |
| m2 | 137.3 ? | 128.5 ? |
| m3 | 60.5 ? | 54.5 ? |
| m4 | 121.0 ? | 126.2 ? |
| m7 | 31.2 ? | 32.8 ? |
| m8 | 77.3 ? | 78.2 ? |
| m9 | 36.7 ? | 36.5 ? |
| m10 | 45.1 ? | 44.0 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/open

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| op1 | 734.9 ? | n/s |
| op2 | 784.5 ? | n/s |
| op3 | 879.2 ? | n/s |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/scan

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| sc1 | 1.1 ? | 1.1 ? |
| sc2 | 72.1 ? | 70.2 ? |
| sc3 | 93.3 ? | 90.1 ? |
| sc4 | 26.2 ? | 24.8 ? |
| sc5 | 8.4 ? | 7.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/sparse

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| p1 | 18.2 ? | 18.5 ? |
| p2 | 6.2 ? | 6.4 ? |
| p3 | 4.5 ? | 4.7 ? |
| p4 | 3.6 ? | 3.9 ? |
| p5 | 21.9 ? | 21.3 ? |
| p6 | 4.7 ? | 4.8 ? |
| p7 | 2.2 ? | 2.2 ? |
| p8 | 1.7 ? | 1.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/strings

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| s1 | 28.9 ? | 29.4 ? |
| s2 | 64.5 ? | 64.6 ? |
| s3 | 1.41s ? | 1.41s ? |
| s4 | 9.0 ? | 10.3 ? |
| s5 | 26.3 ? | 26.8 ? |
| s6 | 15.3 ? | 14.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/triangles

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| t1 | 108.2 ? | 107.9 ? |
| t2 | 103.4 ? | 102.4 ? |
| t3 | 372.9 ? | 390.3 ? |
| t4 | 19.1 ? | 21.1 ? |
| t5 | 248.4 ? | 246.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — snb-interactive

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| ic1 | 26.6 ? | 26.6 ? |
| ic2 | 30.6 ? | 31.5 ? |
| ic3 | 148.0 ? | 143.5 ? |
| ic4 | 30.8 ? | 29.5 ? |
| ic5 | 37.24s ? | 36.31s ? |
| ic6 | 1.04s ? | 991.9 ? |
| ic7 | 100.9 ? | 106.0 ? |
| ic8 | 9.9 ? | 9.8 ? |
| ic9 | 387.1 ? | 408.2 ? |
| is1 | 0.7 ? | 0.6 ? |
| is2 | 10.9 ? | 12.8 ? |
| is3 | 2.4 ? | 3.3 ? |
| is4 | 0.5 ? | 0.3 ? |
| is5 | 0.4 ? | 0.5 ? |
| is6 | 3.6 ? | 3.7 ? |
| is7 | 1.9 ? | 1.7 ? |
| ic10 | 3.82s ? | 3.81s ? |
| ic11 | 6.3 ? | 6.4 ? |
| ic12 | 289.5 ? | error |
| ic13 | 0.8 ? | 0.8 ? |
| ic14 | 203.5 ? | 231.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## finbench-sf1 — custom/math

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| m5 | 64.5 ? | 67.0 ? |
| m6 | 45.7 ? | 45.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## finbench-sf1 — finbench

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| tcr1 | 10.5 ? | 8.3 ? |
| tcr2 | 2.5 ? | 2.3 ? |
| tcr3 | 0.9 ? | 1.0 ? |
| tcr4 | 3.4 ? | 3.9 ? |
| tcr5 | 6.3 ? | 5.7 ? |
| tcr6 | 2.6 ? | 2.1 ? |
| tcr7 | 1.7 ? | 2.3 ? |
| tcr8 | 3.0 ? | 4.3 ? |
| tcr9 | 3.0 ? | 4.2 ? |
| tsr1 | 0.4 ? | 0.5 ? |
| tsr2 | 2.0 ? | 2.1 ? |
| tsr3 | 3.3 ? | 2.9 ? |
| tsr4 | 1.0 ? | 0.9 ? |
| tsr5 | 0.7 ? | 0.9 ? |
| tsr6 | 0.9 ? | 1.2 ? |
| tcr10 | 6.5 ? | 3.7 ? |
| tcr11 | 2.2 ? | 2.2 ? |
| tcr12 | 1.2 ? | 0.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | ladybug4j-bolt | custom/datetime/ts6 | error | BoltError: unexpected response for PULL: Err(UnknownType("b\"\\xb3I\\xcaK\\xbd'\\x82\\xca#9\\xf1\\xc0\\0\\xb3I\\xcaP\\xb6\\xb3~\\xca\\x10\\xb0v\\0\\0\"")) |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic12 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
| snb-sf1 | ladybug4j-bolt | custom/datetime/ts6 | error | BoltError: unexpected response for PULL: Err(UnknownType("b\"\\xb3I\\xcaK\\xbb\\xcd\\x1c\\xca+U#\\xc0\\0\\xb3I\\xcaP\\xb6\\xb3\\x8a\\xca\\x0b4\\xa7\\0\\0\"")) |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic12 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
