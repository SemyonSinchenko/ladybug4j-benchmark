# Run `aws-rb-main`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'relate-bolt': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | relate-bolt |
|---|---:|
| b1 | 93.5 ? |
| b2 | 492.5 ? |
| b3 | 227.1 ? |
| b4 | 566.0 ? |
| b5 | 137.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/degrees

| query | relate-bolt |
|---|---:|
| d1 | 32.7 ? |
| d2 | 24.5 ? |
| d3 | 2.29s ? |
| d4 | 141.8 ? |
| d5 | 418.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/extend

| query | relate-bolt |
|---|---:|
| e1 | 0.5 ? |
| e2 | 0.9 ? |
| e3 | 5.4 ? |
| e4 | 0.4 ? |
| e5 | 2.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/fanout

| query | relate-bolt |
|---|---:|
| f1 | 25.6 ? |
| f2 | 8.8 ? |
| f3 | 16.1 ? |
| f4 | 4.4 ? |
| f5 | 3.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/histogram

| query | relate-bolt |
|---|---:|
| h1 | 67.0 ? |
| h2 | 14.2 ? |
| h3 | 19.8 ? |
| h4 | 2.16s ? |
| h5 | 11.9 ? |
| h6 | 9.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/math

| query | relate-bolt |
|---|---:|
| m1 | 402.5 ? |
| m2 | 706.2 ? |
| m3 | 458.0 ? |
| m4 | 410.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/sparse

| query | relate-bolt |
|---|---:|
| p1 | 20.6 ? |
| p2 | 16.6 ? |
| p3 | 15.9 ? |
| p4 | 15.8 ? |
| p5 | 8.77s ? |
| p6 | 7.12s ? |
| p7 | 6.98s ? |
| p8 | 6.92s ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/strings

| query | relate-bolt |
|---|---:|
| s1 | 119.3 ? |
| s2 | 19.2 ? |
| s3 | 13.61s ? |
| s4 | 10.3 ? |
| s5 | 120.5 ? |
| s6 | 68.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/triangles

| query | relate-bolt |
|---|---:|
| t1 | 3.2 ? |
| t2 | 5.6 ? |
| t3 | 6.6 ? |
| t4 | 2.4 ? |
| t5 | 80.8 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — snb-interactive

| query | relate-bolt |
|---|---:|
| ic1 | 2.1 ? |
| ic2 | 72.3 ? |
| ic3 | 455.4 ? |
| ic4 | 78.9 ? |
| ic5 | 653.2 ? |
| ic6 | 483.7 ? |
| ic7 | 8.9 ? |
| ic8 | 3.2 ? |
| ic9 | 354.4 ? |
| is1 | 0.3 ? |
| is2 | 1.9 ? |
| is3 | 2.9 ? |
| is4 | 0.2 ? |
| is5 | 0.3 ? |
| is6 | 0.3 ? |
| is7 | 1.5 ? |
| ic10 | 179.6 ? |
| ic11 | 18.4 ? |
| ic12 | 292.3 ? |
| ic13 | 0.3 ? |
| ic14 | 112.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## finbench-sf0.1 — custom/math

| query | relate-bolt |
|---|---:|
| m5 | 176.6 ? |
| m6 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – |

## finbench-sf0.1 — finbench

| query | relate-bolt |
|---|---:|
| tcr1 | 0.6 ? |
| tcr2 | 476.2 ? |
| tcr3 | 0.3 ? |
| tcr4 | 0.3 ? |
| tcr5 | 1.3 ? |
| tcr6 | 0.4 ? |
| tcr7 | 0.3 ? |
| tcr8 | 0.7 ? |
| tcr9 | 0.4 ? |
| tsr1 | 0.2 ? |
| tsr2 | 0.7 ? |
| tsr3 | 0.7 ? |
| tsr4 | 0.7 ? |
| tsr5 | 0.7 ? |
| tsr6 | 0.6 ? |
| tcr10 | 0.4 ? |
| tcr11 | 0.4 ? |
| tcr12 | 0.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/boolean

| query | relate-bolt |
|---|---:|
| b1 | 1.15s ? |
| b2 | 8.47s ? |
| b3 | 2.87s ? |
| b4 | 4.39s ? |
| b5 | 2.37s ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/degrees

| query | relate-bolt |
|---|---:|
| d1 | 345.3 ? |
| d2 | 268.5 ? |
| d3 | error |
| d4 | error |
| d5 | 5.41s ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/extend

| query | relate-bolt |
|---|---:|
| e1 | 0.6 ? |
| e2 | 2.0 ? |
| e3 | 20.2 ? |
| e4 | 0.4 ? |
| e5 | 17.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/fanout

| query | relate-bolt |
|---|---:|
| f1 | 198.2 ? |
| f2 | 168.3 ? |
| f3 | 255.3 ? |
| f4 | 142.2 ? |
| f5 | 22.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/histogram

| query | relate-bolt |
|---|---:|
| h1 | 1.58s ? |
| h2 | 367.0 ? |
| h3 | 467.6 ? |
| h4 | 65.51s ? |
| h5 | 253.5 ? |
| h6 | 45.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/math

| query | relate-bolt |
|---|---:|
| m1 | 4.51s ? |
| m2 | 7.47s ? |
| m3 | 7.35s ? |
| m4 | 5.29s ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/sparse

| query | relate-bolt |
|---|---:|
| p1 | 96.8 ? |
| p2 | 91.7 ? |
| p3 | 86.8 ? |
| p4 | 81.0 ? |
| p5 | timeout |
| p6 | 253.88s ? |
| p7 | 245.16s ? |
| p8 | 244.34s ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/strings

| query | relate-bolt |
|---|---:|
| s1 | 2.24s ? |
| s2 | 258.3 ? |
| s3 | timeout |
| s4 | 6.78s ? |
| s5 | 1.32s ? |
| s6 | 852.0 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/triangles

| query | relate-bolt |
|---|---:|
| t1 | 40.1 ? |
| t2 | 81.1 ? |
| t3 | 125.5 ? |
| t4 | 38.0 ? |
| t5 | 298.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — snb-interactive

| query | relate-bolt |
|---|---:|
| ic1 | 13.7 ? |
| ic2 | 433.1 ? |
| ic3 | 5.08s ? |
| ic4 | 510.9 ? |
| ic5 | 8.60s ? |
| ic6 | 4.72s ? |
| ic7 | 47.0 ? |
| ic8 | 19.8 ? |
| ic9 | 3.92s ? |
| is1 | 0.3 ? |
| is2 | 6.7 ? |
| is3 | 7.4 ? |
| is4 | 0.2 ? |
| is5 | 0.3 ? |
| is6 | 0.3 ? |
| is7 | 3.1 ? |
| ic10 | 4.24s ? |
| ic11 | 109.6 ? |
| ic12 | 1.31s ? |
| ic13 | 0.4 ? |
| ic14 | 2.34s ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## finbench-sf1 — custom/math

| query | relate-bolt |
|---|---:|
| m5 | 1.98s ? |
| m6 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – |

## finbench-sf1 — finbench

| query | relate-bolt |
|---|---:|
| tcr1 | 0.8 ? |
| tcr2 | 6.56s ? |
| tcr3 | 0.3 ? |
| tcr4 | 0.3 ? |
| tcr5 | 2.2 ? |
| tcr6 | 0.4 ? |
| tcr7 | 0.4 ? |
| tcr8 | 0.8 ? |
| tcr9 | 0.4 ? |
| tsr1 | 0.2 ? |
| tsr2 | 1.0 ? |
| tsr3 | 1.3 ? |
| tsr4 | 0.9 ? |
| tsr5 | 1.1 ? |
| tsr6 | 1.6 ? |
| tcr10 | 0.4 ? |
| tcr11 | 0.4 ? |
| tcr12 | 0.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf1 | relate-bolt | custom/degrees/d3 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.ClientError.Statement.SemanticError" }), BoltStr |
| snb-sf1 | relate-bolt | custom/degrees/d4 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "This statement tried to build a single value of 2 |
| snb-sf1 | relate-bolt | custom/sparse/p5 | timeout |  |
| snb-sf1 | relate-bolt | custom/strings/s3 | timeout |  |
