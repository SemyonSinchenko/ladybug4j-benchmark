# Run `aws-l4j-main`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug4j': '0.1.0 (7ec36e8)', 'ladybug4j-bolt': '0.1.0 (7ec36e8)'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| b1 | 46.9 | 29.2 | 33.1 |
| b2 | 215.2 | error | error |
| b3 | 102.7 | 30.7 | 30.9 |
| b4 | 183.8 | error | error |
| b5 | 16.4 | 20.6 | 23.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 1.62× (3) | 1.49× (3) |

## snb-sf0.1 — custom/degrees

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| d1 | 7.0 | 12.9 | 13.6 |
| d2 | 52.9 | 10.1 | 10.5 |
| d3 | 177.7 | 94.6 | 90.9 |
| d4 | 166.4 | 38.5 | error |
| d5 | 99.8 | 16.0 | 20.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 2.70× (5) | 2.24× (4) |

## snb-sf0.1 — custom/extend

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| e1 | 1.4 | 7.0 | 7.9 |
| e2 | 2.2 | 4.8 | 6.4 |
| e3 | 2.9 | 7.4 | 11.3 |
| e4 | 1.0 | 5.0 | 6.8 |
| e5 | 6.5 | 18.2 | 22.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.30× (5) | 0.23× (5) |

## snb-sf0.1 — custom/fanout

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| f1 | 109.9 | 11.2 | error |
| f2 | 86.0 | 6.0 | 5.4 |
| f3 | 51.8 | 15.7 | 18.8 |
| f4 | 10.9 | 5.4 | 8.5 |
| f5 | 9.7 | 4.7 | 5.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 4.54× (5) | 3.12× (4) |

## snb-sf0.1 — custom/histogram

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| h1 | 27.1 | 4.5 | 6.2 |
| h2 | 186.2 | 10.2 | 11.9 |
| h3 | 201.3 | 5.3 | 6.2 |
| h4 | 282.9 | 3.5 | 12.5 |
| h5 | 37.6 | 5.0 | 6.7 |
| h6 | 48.7 | 5.0 | 6.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 17.07× (6) | 11.29× (6) |

## snb-sf0.1 — custom/math

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| m1 | 110.3 | 4.2 | error |
| m2 | 185.8 | error | error |
| m3 | 151.2 | error | error |
| m4 | 114.8 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 26.55× (1) | – |

## snb-sf0.1 — custom/sparse

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| p1 | 100.1 | 6.8 | 10.3 |
| p2 | 65.1 | 4.9 | 8.6 |
| p3 | 60.4 | 4.2 | 7.7 |
| p4 | 58.9 | 3.9 | 7.5 |
| p5 | 787.2 | 4.6 | 7.2 |
| p6 | 754.8 | 3.5 | 3.7 |
| p7 | 752.6 | 3.2 | 3.3 |
| p8 | 748.3 | 3.0 | 3.3 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 55.77× (8) | 38.93× (8) |

## snb-sf0.1 — custom/strings

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| s1 | 251.8 | 40.7 | 41.6 |
| s2 | 270.7 | 51.4 | 52.9 |
| s3 | 138.3 | 52.1 | 53.7 |
| s4 | 11.0 | 3.4 | 2.9 |
| s5 | 45.8 | ~~7.9~~ ✗ | error |
| s6 | 6.8 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 4.10× (4) | 4.17× (4) |

## snb-sf0.1 — custom/triangles

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| t1 | 445.8 | 18.4 | 18.4 |
| t2 | 809.9 | 19.4 | 18.1 |
| t3 | 101.1 | 25.1 | 26.2 |
| t4 | 451.3 | 8.6 | 8.7 |
| t5 | 1.17s | 28.5 | 24.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 24.43× (5) | 25.30× (5) |

## snb-sf0.1 — snb-interactive

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| ic1 | 2.6 | error | error |
| ic2 | 35.2 | error | error |
| ic3 | 155.2 | error | error |
| ic4 | 34.8 | 41.1 | error |
| ic5 | 416.2 | error | error |
| ic6 | 105.0 | error | error |
| ic7 | 7.0 | error | error |
| ic8 | 2.0 | 8.6 | 10.0 |
| ic9 | 139.6 | error | error |
| is1 | 0.5 | 1.5 | 1.5 |
| is2 | 1.3 | error | error |
| is3 | 2.5 | error | error |
| is4 | 0.4 | error | error |
| is5 | 0.4 | 1.4 | 1.4 |
| is6 | 0.4 | 7.5 | 7.8 |
| is7 | 0.6 | error | error |
| ic10 | 32.7 | error | error |
| ic11 | 5.2 | 12.9 | 8.5 |
| ic12 | 141.9 | error | error |
| ic13 | 0.6 | error | error |
| ic14 | 51.3 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (21) | 0.28× (6) | 0.23× (5) |

## finbench-sf0.1 — custom/math

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| m5 | 68.2 | 56.2 | 56.7 |
| m6 | n/i | 37.6 ? | 38.8 ? |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 1.21× (1) | 1.20× (1) |

## finbench-sf0.1 — finbench

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| tcr1 | 2.0 | error | error |
| tcr2 | 1.0 | error | error |
| tcr3 | 1.1 | error | error |
| tcr4 | 0.9 | error | error |
| tcr5 | 0.8 | error | error |
| tcr6 | 1.1 | error | error |
| tcr7 | 0.9 | error | error |
| tcr8 | 0.8 | error | error |
| tcr9 | 0.9 | error | error |
| tsr1 | 0.7 | 3.2 | 3.8 |
| tsr2 | 2.9 | error | error |
| tsr3 | 0.9 | error | error |
| tsr4 | 2.9 | error | error |
| tsr5 | 0.8 | error | error |
| tsr6 | 0.7 | 6.4 | 8.0 |
| tcr10 | 2.0 | error | error |
| tcr11 | 1.3 | error | error |
| tcr12 | 1.1 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (18) | 0.15× (2) | 0.13× (2) |

## snb-sf1 — custom/boolean

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| b1 | 527.3 | 70.7 | 83.1 |
| b2 | 3.55s | error | error |
| b3 | 1.76s | 52.8 | 71.2 |
| b4 | 1.24s | error | error |
| b5 | 109.4 | 50.1 | 46.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 8.16× (3) | 7.17× (3) |

## snb-sf1 — custom/degrees

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| d1 | 63.4 | 22.0 | 20.8 |
| d2 | 950.9 | 35.4 | 33.4 |
| d3 | 1.85s | 464.2 | 466.1 |
| d4 | 8.69s | 1.31s | error |
| d5 | 1.37s | 43.4 | 52.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 9.17× (5) | 9.74× (4) |

## snb-sf1 — custom/extend

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| e1 | 1.4 | 5.3 | 5.8 |
| e2 | 4.1 | 5.2 | 6.7 |
| e3 | 7.0 | 10.9 | 15.2 |
| e4 | 0.9 | 30.7 | 32.4 |
| e5 | 35.2 | 55.0 | 60.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.30× (5) | 0.25× (5) |

## snb-sf1 — custom/fanout

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| f1 | 1.12s | 63.6 | error |
| f2 | 2.29s | 38.6 | 39.0 |
| f3 | 763.8 | 100.8 | 103.7 |
| f4 | 132.4 | 17.2 | 21.4 |
| f5 | 52.7 | 15.4 | 17.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 11.59× (5) | 9.52× (4) |

## snb-sf1 — custom/histogram

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| h1 | 919.3 | 35.4 | 36.9 |
| h2 | 4.97s | 114.7 | 121.5 |
| h3 | 5.18s | 36.5 | 36.8 |
| h4 | 7.81s | 31.0 | 31.3 |
| h5 | 727.3 | 16.2 | 16.0 |
| h6 | 535.8 | 35.3 | 36.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 54.92× (6) | 53.59× (6) |

## snb-sf1 — custom/math

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| m1 | 1.15s | 15.6 | error |
| m2 | 1.78s | error | error |
| m3 | 1.66s | error | error |
| m4 | 1.39s | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 73.89× (1) | – |

## snb-sf1 — custom/sparse

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| p1 | 2.08s | 21.7 | 21.3 |
| p2 | 1.05s | 10.7 | 10.5 |
| p3 | 937.7 | 9.2 | 8.3 |
| p4 | 926.6 | 7.6 | 8.5 |
| p5 | 18.38s | 22.9 | 23.2 |
| p6 | 17.40s | 8.0 | 10.8 |
| p7 | 17.32s | 5.0 | 4.9 |
| p8 | 17.34s | 4.6 | 4.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 476.85× (8) | 457.43× (8) |

## snb-sf1 — custom/strings

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| s1 | 3.00s | 256.4 | 255.8 |
| s2 | 3.20s | 488.6 | 488.2 |
| s3 | 3.94s | 1.43s | 1.39s |
| s4 | 40.2 | 7.6 | 3.7 |
| s5 | 463.1 | ~~32.1~~ ✗ | error |
| s6 | 82.8 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 5.78× (4) | 6.95× (4) |

## snb-sf1 — custom/triangles

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| t1 | 15.34s | 111.6 | 114.3 |
| t2 | 30.68s | 105.1 | 105.0 |
| t3 | 2.18s | 374.8 | 362.7 |
| t4 | 9.23s | 25.9 | 34.2 |
| t5 | 8.94s | 244.4 | 240.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 78.82× (5) | 74.98× (5) |

## snb-sf1 — snb-interactive

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| ic1 | 15.3 | error | error |
| ic2 | 151.9 | error | error |
| ic3 | 1.45s | error | error |
| ic4 | 179.1 | 39.9 | error |
| ic5 | 10.38s | error | error |
| ic6 | 1.07s | error | error |
| ic7 | 41.2 | error | error |
| ic8 | 6.1 | 14.8 | 14.9 |
| ic9 | 1.32s | error | error |
| is1 | 0.5 | 1.6 | 1.5 |
| is2 | 3.0 | error | error |
| is3 | 11.1 | error | error |
| is4 | 0.4 | error | error |
| is5 | 0.4 | 2.1 | 2.5 |
| is6 | 0.4 | 40.8 | 40.9 |
| is7 | 0.6 | error | error |
| ic10 | 326.7 | error | error |
| ic11 | 30.8 | 12.0 | 11.9 |
| ic12 | 1.02s | error | error |
| ic13 | 0.6 | error | error |
| ic14 | 847.3 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (21) | 0.38× (6) | 0.23× (5) |

## finbench-sf1 — custom/math

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| m5 | 614.9 | 79.0 | 84.1 |
| m6 | n/i | 52.0 ? | 55.6 ? |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 7.78× (1) | 7.31× (1) |

## finbench-sf1 — finbench

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| tcr1 | 1.9 | error | error |
| tcr2 | 1.2 | error | error |
| tcr3 | 1.1 | error | error |
| tcr4 | 0.8 | error | error |
| tcr5 | 1.0 | error | error |
| tcr6 | 0.8 | error | error |
| tcr7 | 0.9 | error | error |
| tcr8 | 0.7 | error | error |
| tcr9 | 0.8 | error | error |
| tsr1 | 0.7 | 4.0 | 3.6 |
| tsr2 | 2.2 | error | error |
| tsr3 | 1.3 | error | error |
| tsr4 | 4.9 | error | error |
| tsr5 | 1.1 | error | error |
| tsr6 | 1.1 | 6.8 | 9.4 |
| tcr10 | 1.9 | error | error |
| tcr11 | 1.4 | error | error |
| tcr12 | 1.1 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (18) | 0.16× (2) | 0.15× (2) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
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
