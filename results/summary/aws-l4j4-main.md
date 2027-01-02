# Run `aws-l4j4-main`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (92c580d, codegen adaptive)', 'ladybug4j-bolt': '0.1.0 (92c580d)'}
- Git: {'sha': '5d57f6eed42e1e8592c70f7461acc979a9eedecc', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| b1 | 23.6 ? | 21.5 ? |
| b2 | 56.5 ? | 55.8 ? |
| b3 | 12.1 ? | 10.5 ? |
| b4 | 55.2 ? | 44.0 ? |
| b5 | 11.5 ? | 7.4 ? |
| b6 | 2.6 ? | 2.5 ? |
| b7 | 14.4 ? | 13.2 ? |
| b8 | 17.6 ? | 31.8 ? |
| b9 | 21.3 ? | 16.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/cycles

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| c1 | 957.6 ? | 968.4 ? |
| c2 | 146.6 ? | 142.8 ? |
| c3 | 189.8 ? | 181.7 ? |
| c4 | 105.7 ? | 105.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/datetime

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| ts1 | 16.2 ? | 13.2 ? |
| ts2 | 9.6 ? | 11.7 ? |
| ts3 | 11.0 ? | 11.1 ? |
| ts4 | 6.3 ? | 6.9 ? |
| ts5 | 5.2 ? | 6.1 ? |
| ts6 | 8.6 ? | error |
| ts7 | 6.0 ? | 5.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/degrees

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| d1 | 5.9 ? | 6.6 ? |
| d2 | 7.7 ? | 7.2 ? |
| d3 | 91.0 ? | 82.9 ? |
| d4 | 34.0 ? | 34.2 ? |
| d5 | 10.6 ? | 12.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/extend

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| e1 | 2.0 ? | 2.0 ? |
| e2 | 2.2 ? | 2.1 ? |
| e3 | 2.2 ? | 2.2 ? |
| e4 | 1.5 ? | 1.7 ? |
| e5 | 12.5 ? | 12.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/factorization

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| fz1 | 30.1 ? | 30.6 ? |
| fz2 | 107.0 ? | 91.1 ? |
| fz3 | 13.1 ? | 24.1 ? |
| fz4 | 10.3 ? | 8.7 ? |
| fz5 | 5.6 ? | 5.5 ? |
| fz6 | 3.7 ? | 3.8 ? |
| fz7 | 1.8 ? | 1.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/fanout

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| f1 | 8.3 ? | 9.1 ? |
| f2 | 2.3 ? | 2.4 ? |
| f3 | 12.0 ? | 12.2 ? |
| f4 | 2.5 ? | 2.4 ? |
| f5 | 3.7 ? | 3.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/frontier

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| fr1 | 0.8 ? | 0.8 ? |
| fr10 | 1.3 ? | 1.3 ? |
| fr100 | 3.1 ? | 3.1 ? |
| fr1000 | 9.6 ? | 50.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/histogram

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| h1 | 3.0 ? | 3.1 ? |
| h2 | 8.4 ? | 8.2 ? |
| h3 | 3.5 ? | 3.5 ? |
| h4 | 2.8 ? | 2.7 ? |
| h5 | 3.0 ? | 3.1 ? |
| h6 | 3.2 ? | 3.0 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/math

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| m1 | 17.3 ? | 20.5 ? |
| m2 | 17.5 ? | 17.8 ? |
| m3 | 9.8 ? | 9.2 ? |
| m4 | 21.9 ? | 24.0 ? |
| m7 | 5.8 ? | 5.3 ? |
| m8 | 9.6 ? | 10.2 ? |
| m9 | 7.0 ? | 7.1 ? |
| m10 | 7.7 ? | 8.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/open

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| op1 | 714.5 ? | n/s |
| op2 | 772.6 ? | n/s |
| op3 | 849.9 ? | n/s |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/scan

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| sc1 | 0.5 ? | 4.5 ? |
| sc2 | 9.3 ? | 8.8 ? |
| sc3 | 27.3 ? | 24.9 ? |
| sc4 | 5.0 ? | 5.0 ? |
| sc5 | 1.7 ? | 1.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/sparse

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| p1 | 3.6 ? | 3.6 ? |
| p2 | 1.8 ? | 1.8 ? |
| p3 | 1.1 ? | 1.1 ? |
| p4 | 0.8 ? | 0.9 ? |
| p5 | 2.5 ? | 2.7 ? |
| p6 | 1.1 ? | 1.3 ? |
| p7 | 0.9 ? | 0.9 ? |
| p8 | 0.8 ? | 0.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/strings

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| s1 | 6.9 ? | 7.7 ? |
| s2 | 8.4 ? | 9.2 ? |
| s3 | 77.4 ? | 42.0 ? |
| s4 | 9.9 ? | 13.9 ? |
| s5 | 5.5 ? | 4.8 ? |
| s6 | 6.4 ? | 4.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — custom/triangles

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| t1 | 12.8 ? | 12.1 ? |
| t2 | 12.9 ? | 12.2 ? |
| t3 | 25.4 ? | 22.3 ? |
| t4 | 4.9 ? | 4.6 ? |
| t5 | 23.7 ? | 25.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf0.1 — snb-interactive

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| ic1 | 19.4 ? | 14.5 ? |
| ic2 | 10.8 ? | 11.4 ? |
| ic3 | 65.8 ? | 65.2 ? |
| ic4 | 34.2 ? | 33.8 ? |
| ic5 | 1.22s ? | 1.30s ? |
| ic6 | 157.7 ? | 199.7 ? |
| ic7 | 19.6 ? | 19.7 ? |
| ic8 | 3.7 ? | 3.8 ? |
| ic9 | 53.9 ? | 55.3 ? |
| is1 | 0.5 ? | 0.6 ? |
| is2 | 3.1 ? | 3.1 ? |
| is3 | 1.1 ? | 1.5 ? |
| is4 | 0.3 ? | 0.4 ? |
| is5 | 0.5 ? | 0.5 ? |
| is6 | 1.5 ? | 1.6 ? |
| is7 | 19.3 ? | 19.1 ? |
| ic10 | 2.69s ? | 2.63s ? |
| ic11 | 3.6 ? | 3.6 ? |
| ic12 | 69.3 ? | error |
| ic13 | 0.9 ? | 0.7 ? |
| ic14 | 35.1 ? | 32.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## finbench-sf0.1 — custom/math

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| m5 | 38.7 ? | 37.8 ? |
| m6 | 28.4 ? | 31.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## finbench-sf0.1 — finbench

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| tcr1 | 4.9 ? | 4.2 ? |
| tcr2 | 11.0 ? | 10.4 ? |
| tcr3 | 1.3 ? | 1.2 ? |
| tcr4 | 4.5 ? | 4.2 ? |
| tcr5 | 3.1 ? | 3.6 ? |
| tcr6 | 3.9 ? | 3.9 ? |
| tcr7 | 1.7 ? | 2.2 ? |
| tcr8 | 2.1 ? | 3.2 ? |
| tcr9 | 2.7 ? | 3.6 ? |
| tsr1 | 2.2 ? | 1.9 ? |
| tsr2 | 1.9 ? | 1.7 ? |
| tsr3 | 1.9 ? | 2.1 ? |
| tsr4 | 1.0 ? | 0.9 ? |
| tsr5 | 0.9 ? | 0.8 ? |
| tsr6 | 1.1 ? | 0.9 ? |
| tcr10 | 7.6 ? | 6.5 ? |
| tcr11 | 9.7 ? | 7.9 ? |
| tcr12 | 1.0 ? | 0.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/boolean

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| b1 | 37.1 ? | 35.0 ? |
| b2 | 506.0 ? | 502.3 ? |
| b3 | 42.2 ? | 49.7 ? |
| b4 | 81.0 ? | 79.9 ? |
| b5 | 31.5 ? | 34.6 ? |
| b6 | 10.3 ? | 8.4 ? |
| b7 | 90.9 ? | 90.0 ? |
| b8 | 87.8 ? | 87.5 ? |
| b9 | 89.0 ? | 87.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/cycles

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| c1 | 717.4 ? | 722.5 ? |
| c2 | 625.7 ? | 635.5 ? |
| c3 | 696.5 ? | 637.8 ? |
| c4 | 4.94s ? | 4.86s ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/datetime

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| ts1 | 97.5 ? | 93.8 ? |
| ts2 | 43.2 ? | 40.5 ? |
| ts3 | 48.1 ? | 49.9 ? |
| ts4 | 34.0 ? | 31.4 ? |
| ts5 | 29.4 ? | 28.7 ? |
| ts6 | 60.2 ? | error |
| ts7 | 28.2 ? | 27.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/degrees

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| d1 | 20.8 ? | 16.0 ? |
| d2 | 31.5 ? | 30.7 ? |
| d3 | 403.1 ? | 376.3 ? |
| d4 | 1.26s ? | 1.26s ? |
| d5 | 37.0 ? | 36.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/extend

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| e1 | 1.1 ? | 1.3 ? |
| e2 | 2.1 ? | 2.1 ? |
| e3 | 4.8 ? | 4.7 ? |
| e4 | 2.0 ? | 2.0 ? |
| e5 | 51.5 ? | 50.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/factorization

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| fz1 | 88.8 ? | 88.3 ? |
| fz2 | 648.9 ? | 645.2 ? |
| fz3 | 3.6 ? | 4.5 ? |
| fz4 | 54.2 ? | 56.8 ? |
| fz5 | 37.4 ? | 37.3 ? |
| fz6 | 33.2 ? | 32.7 ? |
| fz7 | 2.2 ? | 3.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/fanout

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| f1 | 63.2 ? | 62.8 ? |
| f2 | 21.7 ? | 21.9 ? |
| f3 | 81.2 ? | 81.2 ? |
| f4 | 13.3 ? | 13.5 ? |
| f5 | 13.9 ? | 14.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/frontier

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| fr1 | 1.2 ? | 1.2 ? |
| fr10 | 2.9 ? | 2.9 ? |
| fr100 | 9.2 ? | 9.7 ? |
| fr1000 | 26.2 ? | 67.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/histogram

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| h1 | 34.7 ? | 34.3 ? |
| h2 | 83.8 ? | 57.1 ? |
| h3 | 23.9 ? | 22.3 ? |
| h4 | 32.4 ? | 23.9 ? |
| h5 | 13.4 ? | 12.8 ? |
| h6 | 16.9 ? | 16.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/math

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| m1 | 9.3 ? | 9.5 ? |
| m2 | 157.1 ? | 126.8 ? |
| m3 | 66.7 ? | 57.1 ? |
| m4 | 123.8 ? | 121.2 ? |
| m7 | 29.8 ? | 33.0 ? |
| m8 | 78.9 ? | 78.4 ? |
| m9 | 39.0 ? | 38.4 ? |
| m10 | 42.6 ? | 44.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/open

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| op1 | 738.3 ? | n/s |
| op2 | 795.1 ? | n/s |
| op3 | 895.0 ? | n/s |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/scan

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| sc1 | 0.9 ? | 1.1 ? |
| sc2 | 72.2 ? | 67.6 ? |
| sc3 | 90.7 ? | 90.5 ? |
| sc4 | 27.0 ? | 27.0 ? |
| sc5 | 8.0 ? | 7.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/sparse

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| p1 | 18.0 ? | 18.5 ? |
| p2 | 6.3 ? | 6.4 ? |
| p3 | 4.5 ? | 4.7 ? |
| p4 | 3.8 ? | 4.1 ? |
| p5 | 22.4 ? | 20.6 ? |
| p6 | 4.9 ? | 4.7 ? |
| p7 | 2.2 ? | 2.3 ? |
| p8 | 1.9 ? | 1.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/strings

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| s1 | 30.6 ? | 30.1 ? |
| s2 | 65.6 ? | 63.9 ? |
| s3 | 1.45s ? | 1.45s ? |
| s4 | 10.6 ? | 9.1 ? |
| s5 | 27.2 ? | 27.8 ? |
| s6 | 14.4 ? | 13.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/triangles

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| t1 | 113.1 ? | 116.7 ? |
| t2 | 109.8 ? | 111.2 ? |
| t3 | 393.2 ? | 394.8 ? |
| t4 | 19.5 ? | 21.5 ? |
| t5 | 253.3 ? | 260.0 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — snb-interactive

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| ic1 | 26.6 ? | 25.9 ? |
| ic2 | 32.0 ? | 32.2 ? |
| ic3 | 476.8 ? | 486.8 ? |
| ic4 | 31.6 ? | 30.3 ? |
| ic5 | 21.52s ? | 18.38s ? |
| ic6 | 691.7 ? | 707.5 ? |
| ic7 | 106.8 ? | 124.3 ? |
| ic8 | 9.9 ? | 10.1 ? |
| ic9 | 348.5 ? | 373.6 ? |
| is1 | 0.6 ? | 0.6 ? |
| is2 | 8.9 ? | 11.4 ? |
| is3 | 3.2 ? | 3.6 ? |
| is4 | 0.4 ? | 0.3 ? |
| is5 | 0.5 ? | 0.5 ? |
| is6 | 3.8 ? | 3.6 ? |
| is7 | 155.2 ? | 155.3 ? |
| ic10 | error | error |
| ic11 | 7.0 ? | 6.9 ? |
| ic12 | 279.7 ? | error |
| ic13 | 0.9 ? | 0.8 ? |
| ic14 | 211.3 ? | 224.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## finbench-sf1 — custom/math

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| m5 | 65.8 ? | 63.3 ? |
| m6 | 47.0 ? | 44.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## finbench-sf1 — finbench

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| tcr1 | 7.7 ? | 7.0 ? |
| tcr2 | 2.2 ? | 2.3 ? |
| tcr3 | 1.2 ? | 1.1 ? |
| tcr4 | 3.4 ? | 3.9 ? |
| tcr5 | 6.3 ? | 6.1 ? |
| tcr6 | 1.8 ? | 2.0 ? |
| tcr7 | 2.0 ? | 2.3 ? |
| tcr8 | 3.2 ? | 4.4 ? |
| tcr9 | 5.5 ? | 4.0 ? |
| tsr1 | 0.4 ? | 0.6 ? |
| tsr2 | 3.1 ? | 2.1 ? |
| tsr3 | 3.5 ? | 2.6 ? |
| tsr4 | 0.7 ? | 0.9 ? |
| tsr5 | 0.7 ? | 0.9 ? |
| tsr6 | 0.9 ? | 1.1 ? |
| tcr10 | 5.8 ? | 5.8 ? |
| tcr11 | 2.0 ? | 2.2 ? |
| tcr12 | 1.2 ? | 1.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | ladybug4j-bolt | custom/datetime/ts6 | error | BoltError: unexpected response for PULL: Err(UnknownType("b\"\\xb3I\\xcaK\\xbd'\\x82\\xca#9\\xf1\\xc0\\0\\xb3I\\xcaP\\xb6\\xb3~\\xca\\x10\\xb0v\\0\\0\"")) |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic12 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
| snb-sf1 | ladybug4j | snb-interactive/ic10 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 60 of pipeline 13 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: memory limit  |
| snb-sf1 | ladybug4j-bolt | custom/datetime/ts6 | error | BoltError: unexpected response for PULL: Err(UnknownType("b\"\\xb3I\\xcaK\\xbb\\xcd\\x1c\\xca+U#\\xc0\\0\\xb3I\\xcaP\\xb6\\xb3\\x8a\\xca\\x0b4\\xa7\\0\\0\"")) |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic10 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.TransactionMemoryLimit" } |
| snb-sf1 | ladybug4j-bolt | snb-interactive/ic12 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
