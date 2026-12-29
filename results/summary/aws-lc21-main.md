# Run `aws-lc21-main`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'lance-csr': '0.21.0'}
- Git: {'sha': 'b56a06f755b86bb7c29af75de5b9e6054a0df2ff', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | lance-csr |
|---|---:|
| b1 | 4.6 ? |
| b2 | 18.7 ? |
| b3 | 7.1 ? |
| b4 | 9.1 ? |
| b5 | 10.3 ? |
| b6 | 16.4 ? |
| b7 | 13.6 ? |
| b8 | 10.4 ? |
| b9 | 13.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/cycles

| query | lance-csr |
|---|---:|
| c1 | 659.3 ? |
| c2 | 720.4 ? |
| c3 | 69.0 ? |
| c4 | 622.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/degrees

| query | lance-csr |
|---|---:|
| d1 | 10.9 ? |
| d2 | 5.5 ? |
| d3 | 25.0 ? |
| d4 | 220.9 ? |
| d5 | 52.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/extend

| query | lance-csr |
|---|---:|
| e1 | 3.3 ? |
| e2 | 2.5 ? |
| e3 | 4.6 ? |
| e4 | 0.5 ? |
| e5 | 5.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/factorization

| query | lance-csr |
|---|---:|
| fz1 | 91.1 ? |
| fz2 | 47.6 ? |
| fz3 | 4.9 ? |
| fz4 | 35.2 ? |
| fz5 | 17.4 ? |
| fz6 | 18.0 ? |
| fz7 | 3.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/fanout

| query | lance-csr |
|---|---:|
| f1 | 15.4 ? |
| f2 | 12.6 ? |
| f3 | 9.1 ? |
| f4 | 5.0 ? |
| f5 | 1.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/frontier

| query | lance-csr |
|---|---:|
| fr1 | 2.8 ? |
| fr10 | 3.1 ? |
| fr100 | 7.0 ? |
| fr1000 | 42.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/histogram

| query | lance-csr |
|---|---:|
| h1 | 5.8 ? |
| h2 | 22.6 ? |
| h3 | 14.9 ? |
| h4 | 13.0 ? |
| h5 | 6.3 ? |
| h6 | 5.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/math

| query | lance-csr |
|---|---:|
| m1 | 2.8 ? |
| m2 | 10.1 ? |
| m3 | 17.7 ? |
| m4 | 8.2 ? |
| m7 | 1.7 ? |
| m8 | 1.9 ? |
| m9 | 2.5 ? |
| m10 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/sparse

| query | lance-csr |
|---|---:|
| p1 | 9.0 ? |
| p2 | 5.8 ? |
| p3 | 5.3 ? |
| p4 | 5.2 ? |
| p5 | 7.7 ? |
| p6 | 6.1 ? |
| p7 | 5.4 ? |
| p8 | 5.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/strings

| query | lance-csr |
|---|---:|
| s1 | error |
| s2 | 44.6 ? |
| s3 | 250.4 ? |
| s4 | 7.8 ? |
| s5 | 9.2 ? |
| s6 | 2.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/triangles

| query | lance-csr |
|---|---:|
| t1 | 29.9 ? |
| t2 | 81.9 ? |
| t3 | 6.6 ? |
| t4 | 21.7 ? |
| t5 | 6.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — snb-interactive

| query | lance-csr |
|---|---:|
| ic1 | 53.2 ? |
| ic2 | 20.4 ? |
| ic3 | 78.5 ? |
| ic4 | 39.1 ? |
| ic5 | 54.7 ? |
| ic6 | 16.2 ? |
| ic7 | 32.3 ? |
| ic8 | 7.3 ? |
| ic9 | 27.0 ? |
| is1 | 0.7 ? |
| is2 | 17.5 ? |
| is3 | 1.3 ? |
| is4 | 0.7 ? |
| is5 | 0.8 ? |
| is6 | 4.8 ? |
| is7 | 2.1 ? |
| ic10 | 44.7 ? |
| ic11 | 14.9 ? |
| ic12 | 1.86s ? |
| ic13 | 1.7 ? |
| ic14 | 116.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## finbench-sf0.1 — custom/math

| query | lance-csr |
|---|---:|
| m5 | 3.9 ? |
| m6 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – |

## finbench-sf0.1 — finbench

| query | lance-csr |
|---|---:|
| tcr1 | 27.5 ? |
| tcr2 | 34.3 ? |
| tcr3 | 21.3 ? |
| tcr4 | 18.8 ? |
| tcr5 | 39.9 ? |
| tcr6 | 6.4 ? |
| tcr7 | 7.0 ? |
| tcr8 | 25.2 ? |
| tcr9 | 13.6 ? |
| tsr1 | 0.6 ? |
| tsr2 | 8.5 ? |
| tsr3 | 7.6 ? |
| tsr4 | 4.0 ? |
| tsr5 | 3.9 ? |
| tsr6 | 3.8 ? |
| tcr10 | 25.7 ? |
| tcr11 | 7.8 ? |
| tcr12 | 3.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/boolean

| query | lance-csr |
|---|---:|
| b1 | 13.6 ? |
| b2 | 133.8 ? |
| b3 | 27.4 ? |
| b4 | 43.4 ? |
| b5 | 50.9 ? |
| b6 | 105.9 ? |
| b7 | 75.8 ? |
| b8 | 27.9 ? |
| b9 | 34.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/cycles

| query | lance-csr |
|---|---:|
| c1 | 6.96s ? |
| c2 | 7.40s ? |
| c3 | 393.8 ? |
| c4 | 3.78s ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/degrees

| query | lance-csr |
|---|---:|
| d1 | 38.0 ? |
| d2 | 15.2 ? |
| d3 | 173.0 ? |
| d4 | 4.70s ? |
| d5 | 240.0 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/extend

| query | lance-csr |
|---|---:|
| e1 | 4.0 ? |
| e2 | 3.4 ? |
| e3 | 5.5 ? |
| e4 | 0.6 ? |
| e5 | 9.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/factorization

| query | lance-csr |
|---|---:|
| fz1 | 644.6 ? |
| fz2 | 620.8 ? |
| fz3 | 143.5 ? |
| fz4 | 809.5 ? |
| fz5 | 290.0 ? |
| fz6 | 311.3 ? |
| fz7 | 43.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/fanout

| query | lance-csr |
|---|---:|
| f1 | 90.3 ? |
| f2 | 232.5 ? |
| f3 | 92.1 ? |
| f4 | 33.2 ? |
| f5 | 5.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/frontier

| query | lance-csr |
|---|---:|
| fr1 | 3.0 ? |
| fr10 | 4.2 ? |
| fr100 | 16.0 ? |
| fr1000 | 129.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/histogram

| query | lance-csr |
|---|---:|
| h1 | 16.5 ? |
| h2 | 404.0 ? |
| h3 | 267.4 ? |
| h4 | 222.4 ? |
| h5 | 15.0 ? |
| h6 | 26.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/math

| query | lance-csr |
|---|---:|
| m1 | 19.3 ? |
| m2 | 24.2 ? |
| m3 | 33.0 ? |
| m4 | 96.9 ? |
| m7 | 10.0 ? |
| m8 | 9.9 ? |
| m9 | 13.6 ? |
| m10 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/sparse

| query | lance-csr |
|---|---:|
| p1 | 55.6 ? |
| p2 | 16.9 ? |
| p3 | 13.3 ? |
| p4 | 12.2 ? |
| p5 | 62.7 ? |
| p6 | 18.9 ? |
| p7 | 14.5 ? |
| p8 | 13.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/strings

| query | lance-csr |
|---|---:|
| s1 | error |
| s2 | 405.1 ? |
| s3 | 2.07s ? |
| s4 | 10.7 ? |
| s5 | 66.4 ? |
| s6 | 7.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/triangles

| query | lance-csr |
|---|---:|
| t1 | 621.2 ? |
| t2 | 2.21s ? |
| t3 | 140.7 ? |
| t4 | 126.7 ? |
| t5 | 164.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — snb-interactive

| query | lance-csr |
|---|---:|
| ic1 | 62.6 ? |
| ic2 | 184.6 ? |
| ic3 | 236.0 ? |
| ic4 | 160.2 ? |
| ic5 | 233.9 ? |
| ic6 | 88.1 ? |
| ic7 | 82.0 ? |
| ic8 | 13.5 ? |
| ic9 | 261.5 ? |
| is1 | 0.8 ? |
| is2 | 46.0 ? |
| is3 | 1.7 ? |
| is4 | 0.7 ? |
| is5 | 0.8 ? |
| is6 | 6.6 ? |
| is7 | 1.9 ? |
| ic10 | 94.8 ? |
| ic11 | 42.0 ? |
| ic12 | 9.64s ? |
| ic13 | 1.7 ? |
| ic14 | 254.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## finbench-sf1 — custom/math

| query | lance-csr |
|---|---:|
| m5 | 10.6 ? |
| m6 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – |

## finbench-sf1 — finbench

| query | lance-csr |
|---|---:|
| tcr1 | 30.6 ? |
| tcr2 | 36.6 ? |
| tcr3 | 255.7 ? |
| tcr4 | 18.3 ? |
| tcr5 | 45.3 ? |
| tcr6 | 6.2 ? |
| tcr7 | 7.1 ? |
| tcr8 | 31.7 ? |
| tcr9 | 13.6 ? |
| tsr1 | 0.6 ? |
| tsr2 | 9.0 ? |
| tsr3 | 8.7 ? |
| tsr4 | 3.6 ? |
| tsr5 | 4.4 ? |
| tsr6 | 4.4 ? |
| tcr10 | 25.2 ? |
| tcr11 | 9.2 ? |
| tcr12 | 3.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | lance-csr | custom/strings/s1 | error | ValueError: Query planning error: no combination of relationship types and labels in this pattern is consistent with the configured endpoint labels |
| snb-sf1 | lance-csr | custom/strings/s1 | error | ValueError: Query planning error: no combination of relationship types and labels in this pattern is consistent with the configured endpoint labels |
