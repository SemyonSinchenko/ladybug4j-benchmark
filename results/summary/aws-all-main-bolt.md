# Run `aws-all-main`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (7ec36e8)', 'ladybug4j-bolt': '0.1.0 (7ec36e8)', 'lance-csr': '0.20.0', 'neo4j-community': '2026.11.0', 'relate': '1.7.0', 'relate-bolt': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}
- Merged from runs ['aws-cx1', 'aws-rb-main', 'aws-l4j-main', 'aws-math-fix1', 'aws-main-try1'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| b1 | 46.9 | 93.5 | 33.1 |
| b2 | 215.2 | 492.5 | error |
| b3 | 102.7 | 227.1 | 30.9 |
| b4 | 183.8 | 566.0 | error |
| b5 | 16.4 | 137.6 | 23.4 |
| b6 | 45.3 | 13.5 |  |
| b7 | 210.9 | 948.1 |  |
| b8 | 529.5 | 1.50s |  |
| b9 | 364.5 | 523.6 |  |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 0.45× (9) | 1.49× (3) |

## snb-sf0.1 — custom/degrees

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| d1 | 7.0 | 32.7 | 13.6 |
| d2 | 52.9 | 24.5 | 10.5 |
| d3 | 177.7 | 2.29s | 90.9 |
| d4 | 166.4 | 141.8 | error |
| d5 | 99.8 | 418.4 | 20.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.40× (5) | 2.24× (4) |

## snb-sf0.1 — custom/extend

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| e1 | 1.4 | 0.5 | 7.9 |
| e2 | 2.2 | 0.9 | 6.4 |
| e3 | 2.9 | 5.4 | 11.3 |
| e4 | 1.0 | 0.4 | 6.8 |
| e5 | 6.5 | 2.2 | 22.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 1.95× (5) | 0.23× (5) |

## snb-sf0.1 — custom/fanout

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| f1 | 109.9 | 25.6 | error |
| f2 | 86.0 | 8.8 | 5.4 |
| f3 | 51.8 | 16.1 | 18.8 |
| f4 | 10.9 | 4.4 | 8.5 |
| f5 | 9.7 | 3.9 | 5.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 3.82× (5) | 3.12× (4) |

## snb-sf0.1 — custom/histogram

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| h1 | 27.1 | 67.0 | 6.2 |
| h2 | 186.2 | 14.2 | 11.9 |
| h3 | 201.3 | 19.8 | 6.2 |
| h4 | 282.9 | 2.16s | 12.5 |
| h5 | 37.6 | 11.9 | 6.7 |
| h6 | 48.7 | 9.4 | 6.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 2.21× (6) | 11.29× (6) |

## snb-sf0.1 — custom/math

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| m1 | 110.3 | 402.5 | error |
| m2 | 185.8 | 706.2 | error |
| m3 | 151.2 | 458.0 | error |
| m4 | 114.8 | 410.2 | error |
| m7 | 85.8 | 150.3 |  |
| m8 | 115.9 | 436.0 |  |
| m9 | 202.0 | 697.7 |  |
| m10 | n/i | n/i |  |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 0.31× (7) | – |

## snb-sf0.1 — custom/sparse

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| p1 | 100.1 | 20.6 | 10.3 |
| p2 | 65.1 | 16.6 | 8.6 |
| p3 | 60.4 | 15.9 | 7.7 |
| p4 | 58.9 | 15.8 | 7.5 |
| p5 | 787.2 | 8.77s | 7.2 |
| p6 | 754.8 | 7.12s | 3.7 |
| p7 | 752.6 | 6.98s | 3.3 |
| p8 | 748.3 | 6.92s | 3.3 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 0.64× (8) | 38.93× (8) |

## snb-sf0.1 — custom/strings

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| s1 | 251.8 | 119.3 | 41.6 |
| s2 | 270.7 | 19.2 | 52.9 |
| s3 | 138.3 | 13.61s | 53.7 |
| s4 | 11.0 | 10.3 | 2.9 |
| s5 | 45.8 | 120.5 | error |
| s6 | 6.8 | 68.9 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 0.48× (6) | 4.17× (4) |

## snb-sf0.1 — custom/triangles

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| t1 | 445.8 | 3.2 | 18.4 |
| t2 | 809.9 | 5.6 | 18.1 |
| t3 | 101.1 | 6.6 | 26.2 |
| t4 | 451.3 | 2.4 | 8.7 |
| t5 | 1.17s | 80.8 | 24.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 60.88× (5) | 25.30× (5) |

## snb-sf0.1 — snb-interactive

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| ic1 | 2.6 | 2.1 | error |
| ic2 | 35.2 | 72.3 | error |
| ic3 | 155.2 | 455.4 | error |
| ic4 | 34.8 | 78.9 | error |
| ic5 | 416.2 | 653.2 | error |
| ic6 | 105.0 | 483.7 | error |
| ic7 | 7.0 | 8.9 | error |
| ic8 | 2.0 | 3.2 | 10.0 |
| ic9 | 139.6 | 354.4 | error |
| is1 | 0.5 | 0.3 | 1.5 |
| is2 | 1.3 | 1.9 | error |
| is3 | 2.5 | 2.9 | error |
| is4 | 0.4 | 0.2 | error |
| is5 | 0.4 | 0.3 | 1.4 |
| is6 | 0.4 | 0.3 | 7.8 |
| is7 | 0.6 | 1.5 | error |
| ic10 | 32.7 | 179.6 | error |
| ic11 | 5.2 | 18.4 | 8.5 |
| ic12 | 141.9 | 292.3 | error |
| ic13 | 0.6 | 0.3 | error |
| ic14 | 51.3 | 112.4 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (21) | 0.64× (21) | 0.23× (5) |

## finbench-sf0.1 — custom/math

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| m5 | 68.2 | 176.6 | 56.7 |
| m6 | n/i | n/i | 38.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 0.39× (1) | 1.20× (1) |

## finbench-sf0.1 — custom/timepaths

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| tp1 | 299.0 | 261.2 |  |
| tp2 | 548.5 | 596.7 |  |
| tp3 | 215.5 | 181.8 |  |
| tp4 | n/i | n/i |  |
| tp5 | 114.3 | 181.3 |  |
| tp6 | 195.3 | 16.8 |  |
| tp7 | 162.3 | 111.4 |  |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 1.54× (6) | – |

## finbench-sf0.1 — finbench

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| tcr1 | 2.0 | 0.6 | error |
| tcr2 | 1.0 | 476.2 | error |
| tcr3 | 1.1 | 0.3 | error |
| tcr4 | 0.9 | 0.3 | error |
| tcr5 | 0.8 | 1.3 | error |
| tcr6 | 1.1 | 0.4 | error |
| tcr7 | 0.9 | 0.3 | error |
| tcr8 | 0.8 | 0.7 | error |
| tcr9 | 0.9 | 0.4 | error |
| tsr1 | 0.7 | 0.2 | 3.8 |
| tsr2 | 2.9 | 0.7 | error |
| tsr3 | 0.9 | 0.7 | error |
| tsr4 | 2.9 | 0.7 | error |
| tsr5 | 0.8 | 0.7 | error |
| tsr6 | 0.7 | 0.6 | 8.0 |
| tcr10 | 2.0 | 0.4 | error |
| tcr11 | 1.3 | 0.4 | error |
| tcr12 | 1.1 | 0.3 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (18) | 1.65× (18) | 0.13× (2) |

## snb-sf1 — custom/boolean

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| b1 | 527.3 | 1.15s | 83.1 |
| b2 | 3.55s | 8.47s | error |
| b3 | 1.76s | 2.87s | 71.2 |
| b4 | 1.24s | 4.39s | error |
| b5 | 109.4 | 2.37s | 46.5 |
| b6 | 418.8 | 62.9 |  |
| b7 | 2.50s | 11.00s |  |
| b8 | 5.49s | 16.95s |  |
| b9 | 3.97s | 4.03s |  |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 0.45× (9) | 7.17× (3) |

## snb-sf1 — custom/degrees

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| d1 | 63.4 | 345.3 | 20.8 |
| d2 | 950.9 | 268.5 | 33.4 |
| d3 | 1.85s | error | 466.1 |
| d4 | 8.69s | error | error |
| d5 | 1.37s | 5.41s | 52.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.55× (3) | 9.74× (4) |

## snb-sf1 — custom/extend

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| e1 | 1.4 | 0.6 | 5.8 |
| e2 | 4.1 | 2.0 | 6.7 |
| e3 | 7.0 | 20.2 | 15.2 |
| e4 | 0.9 | 0.4 | 32.4 |
| e5 | 35.2 | 17.2 | 60.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 1.54× (5) | 0.25× (5) |

## snb-sf1 — custom/fanout

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| f1 | 1.12s | 198.2 | error |
| f2 | 2.29s | 168.3 | 39.0 |
| f3 | 763.8 | 255.3 | 103.7 |
| f4 | 132.4 | 142.2 | 21.4 |
| f5 | 52.7 | 22.6 | 17.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 3.47× (5) | 9.52× (4) |

## snb-sf1 — custom/histogram

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| h1 | 919.3 | 1.58s | 36.9 |
| h2 | 4.97s | 367.0 | 121.5 |
| h3 | 5.18s | 467.6 | 36.8 |
| h4 | 7.81s | 65.51s | 31.3 |
| h5 | 727.3 | 253.5 | 16.0 |
| h6 | 535.8 | 45.9 | 36.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 2.65× (6) | 53.59× (6) |

## snb-sf1 — custom/math

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| m1 | 1.15s | 4.51s | error |
| m2 | 1.78s | 7.47s | error |
| m3 | 1.66s | 7.35s | error |
| m4 | 1.39s | 5.29s | error |
| m7 | 953.6 | 3.51s |  |
| m8 | 1.24s | 6.15s |  |
| m9 | 2.15s | 9.15s |  |
| m10 | n/i | n/i |  |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 0.24× (7) | – |

## snb-sf1 — custom/sparse

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| p1 | 2.08s | 96.8 | 21.3 |
| p2 | 1.05s | 91.7 | 10.5 |
| p3 | 937.7 | 86.8 | 8.3 |
| p4 | 926.6 | 81.0 | 8.5 |
| p5 | 18.38s | timeout | 23.2 |
| p6 | 17.40s | 253.88s | 10.8 |
| p7 | 17.32s | 245.16s | 4.9 |
| p8 | 17.34s | 244.34s | 4.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 1.40× (7) | 457.43× (8) |

## snb-sf1 — custom/strings

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| s1 | 3.00s | 2.24s | 255.8 |
| s2 | 3.20s | 258.3 | 488.2 |
| s3 | 3.94s | timeout | 1.39s |
| s4 | 40.2 | 6.78s | 3.7 |
| s5 | 463.1 | 1.32s | error |
| s6 | 82.8 | 852.0 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 0.32× (5) | 6.95× (4) |

## snb-sf1 — custom/triangles

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| t1 | 15.34s | 40.1 | 114.3 |
| t2 | 30.68s | 81.1 | 105.0 |
| t3 | 2.18s | 125.5 | 362.7 |
| t4 | 9.23s | 38.0 | 34.2 |
| t5 | 8.94s | 298.7 | 240.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 112.87× (5) | 74.98× (5) |

## snb-sf1 — snb-interactive

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| ic1 | 15.3 | 13.7 | error |
| ic2 | 151.9 | 433.1 | error |
| ic3 | 1.45s | 5.08s | error |
| ic4 | 179.1 | 510.9 | error |
| ic5 | 10.38s | 8.60s | error |
| ic6 | 1.07s | 4.72s | error |
| ic7 | 41.2 | 47.0 | error |
| ic8 | 6.1 | 19.8 | 14.9 |
| ic9 | 1.32s | 3.92s | error |
| is1 | 0.5 | 0.3 | 1.5 |
| is2 | 3.0 | 6.7 | error |
| is3 | 11.1 | 7.4 | error |
| is4 | 0.4 | 0.2 | error |
| is5 | 0.4 | 0.3 | 2.5 |
| is6 | 0.4 | 0.3 | 40.9 |
| is7 | 0.6 | 3.1 | error |
| ic10 | 326.7 | 4.24s | error |
| ic11 | 30.8 | 109.6 | 11.9 |
| ic12 | 1.02s | 1.31s | error |
| ic13 | 0.6 | 0.4 | error |
| ic14 | 847.3 | 2.34s | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (21) | 0.58× (21) | 0.23× (5) |

## finbench-sf1 — custom/math

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| m5 | 614.9 | 1.98s | 84.1 |
| m6 | n/i | n/i | 55.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 0.31× (1) | 7.31× (1) |

## finbench-sf1 — custom/timepaths

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| tp1 | 2.70s | 3.01s |  |
| tp2 | 4.76s | 6.90s |  |
| tp3 | 1.95s | 1.99s |  |
| tp4 | n/i | n/i |  |
| tp5 | 1.08s | 1.91s |  |
| tp6 | 1.66s | 268.7 |  |
| tp7 | 1.28s | 1.24s |  |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 1.14× (6) | – |

## finbench-sf1 — finbench

| query | neo4j-community | relate-bolt | ladybug4j-bolt |
|---|---:|---:|---:|
| tcr1 | 1.9 | 0.8 | error |
| tcr2 | 1.2 | 6.56s | error |
| tcr3 | 1.1 | 0.3 | error |
| tcr4 | 0.8 | 0.3 | error |
| tcr5 | 1.0 | 2.2 | error |
| tcr6 | 0.8 | 0.4 | error |
| tcr7 | 0.9 | 0.4 | error |
| tcr8 | 0.7 | 0.8 | error |
| tcr9 | 0.8 | 0.4 | error |
| tsr1 | 0.7 | 0.2 | 3.6 |
| tsr2 | 2.2 | 1.0 | error |
| tsr3 | 1.3 | 1.3 | error |
| tsr4 | 4.9 | 0.9 | error |
| tsr5 | 1.1 | 1.1 | error |
| tsr6 | 1.1 | 1.6 | 9.4 |
| tcr10 | 1.9 | 0.4 | error |
| tcr11 | 1.4 | 0.4 | error |
| tcr12 | 1.1 | 0.3 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (18) | 1.23× (18) | 0.15× (2) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf1 | relate-bolt | custom/degrees/d3 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.ClientError.Statement.SemanticError" }), BoltStr |
| snb-sf1 | relate-bolt | custom/degrees/d4 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "This statement tried to build a single value of 2 |
| snb-sf1 | relate-bolt | custom/sparse/p5 | timeout |  |
| snb-sf1 | relate-bolt | custom/strings/s3 | timeout |  |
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
