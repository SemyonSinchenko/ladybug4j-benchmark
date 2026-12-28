# Run `rb-dev1`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1, 'budget_s': 5.0}, 'timeout_s': 120.0, 'measure_budget_s': 5.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0', 'relate': '1.7.0', 'relate-bolt': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## lsqb-sf0.1 — lsqb

| query | neo4j-community | relate | relate-bolt |
|---|---:|---:|---:|
| q1 | 762.4 | 35.9 | 40.6 |
| q2 | 205.8 | 30.1 | 34.7 |
| q3 | 363.4 | 6.4 | 7.4 |
| q4 | 817.2 | 9.9 | 12.3 |
| q5 | 652.3 | 82.3 | 90.7 |
| q6 | 1.68s | 22.4 | 25.7 |
| q7 | error | 13.2 | 16.8 |
| q8 | 818.0 | 117.6 | 147.8 |
| q9 | 2.22s | 36.7 | 41.3 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 25.36× (8) | 21.78× (8) |

## snb-sf0.1 — custom/boolean

| query | neo4j-community | relate | relate-bolt |
|---|---:|---:|---:|
| b1 | 80.7 | 87.9 | 80.8 |
| b2 | 204.5 | 578.8 | 403.3 |
| b3 | 121.2 | 279.0 | 186.4 |
| b4 | 177.5 | 534.3 | 437.2 |
| b5 | 28.3 | 129.4 | 96.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.40× (5) | 0.52× (5) |

## snb-sf0.1 — custom/degrees

| query | neo4j-community | relate | relate-bolt |
|---|---:|---:|---:|
| d1 | 27.4 | 57.1 | 29.5 |
| d2 | 63.6 | 42.7 | 23.0 |
| d3 | 199.4 | 2.23s | 1.77s |
| d4 | 160.8 | 142.8 | 126.2 |
| d5 | 93.8 | 373.8 | 357.1 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.45× (5) | 0.63× (5) |

## snb-sf0.1 — custom/extend

| query | neo4j-community | relate | relate-bolt |
|---|---:|---:|---:|
| e1 | 5.9 | 0.4 | 0.7 |
| e2 | 4.8 | 0.9 | 1.0 |
| e3 | 7.2 | 5.2 | 5.6 |
| e4 | 3.2 | 0.3 | 0.5 |
| e5 | 10.8 | 2.3 | 2.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 5.54× (5) | 4.53× (5) |

## snb-sf0.1 — custom/fanout

| query | neo4j-community | relate | relate-bolt |
|---|---:|---:|---:|
| f1 | 92.1 | 36.3 | 34.6 |
| f2 | 80.2 | 16.1 | 16.4 |
| f3 | 51.7 | 14.6 | 15.0 |
| f4 | 13.8 | 4.1 | 5.4 |
| f5 | 10.9 | 3.5 | 3.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 3.42× (5) | 3.20× (5) |

## snb-sf0.1 — custom/histogram

| query | neo4j-community | relate | relate-bolt |
|---|---:|---:|---:|
| h1 | 26.1 | 65.4 | 65.6 |
| h2 | 194.3 | 29.5 | 28.1 |
| h3 | 230.0 | 37.4 | 36.0 |
| h4 | 311.1 | 2.17s | 1.92s |
| h5 | 41.3 | 20.7 | 20.2 |
| h6 | 56.5 | 14.8 | 13.3 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 1.61× (6) | 1.71× (6) |

## snb-sf0.1 — custom/math

| query | neo4j-community | relate | relate-bolt |
|---|---:|---:|---:|
| m1 | 98.2 | 355.4 | 304.5 |
| m2 | 155.6 | 654.6 | 573.8 |
| m3 | 129.6 | 413.1 | 343.4 |
| m4 | 107.5 | 336.7 | 288.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 0.28× (4) | 0.33× (4) |

## snb-sf0.1 — custom/sparse

| query | neo4j-community | relate | relate-bolt |
|---|---:|---:|---:|
| p1 | 89.8 | 24.8 | 23.7 |
| p2 | 63.1 | 21.8 | 25.3 |
| p3 | 66.4 | 21.9 | 20.8 |
| p4 | 60.2 | 21.2 | 22.7 |
| p5 | 663.6 | 8.11s | 7.68s |
| p6 | 613.9 | 6.63s | 6.83s |
| p7 | 596.6 | 7.16s | 5.84s |
| p8 | 612.9 | 6.19s | 6.71s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 0.52× (8) | 0.53× (8) |

## snb-sf0.1 — custom/strings

| query | neo4j-community | relate | relate-bolt |
|---|---:|---:|---:|
| s1 | 219.7 | 143.9 | 82.4 |
| s2 | 230.3 | 31.6 | 28.4 |
| s3 | 149.1 | 12.57s | 11.30s |
| s4 | 19.3 | 10.0 | 10.3 |
| s5 | 44.7 | 99.2 | 100.5 |
| s6 | 12.3 | 70.7 | 57.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 0.52× (6) | 0.61× (6) |

## snb-sf0.1 — custom/triangles

| query | neo4j-community | relate | relate-bolt |
|---|---:|---:|---:|
| t1 | 394.4 | 6.5 | 4.4 |
| t2 | 692.4 | 12.7 | 8.4 |
| t3 | 126.2 | 19.9 | 10.2 |
| t4 | 386.6 | 4.4 | 3.5 |
| t5 | 1.02s | 78.3 | 61.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 29.95× (5) | 44.20× (5) |

## snb-sf0.1 — snb-bi

| query | neo4j-community | relate | relate-bolt |
|---|---:|---:|---:|
| bi1 | 127.8 | 265.9 | 157.2 |
| bi2 | 10.2 | 18.8 | 23.3 |
| bi3 | 40.7 | 112.8 | 134.8 |
| bi4 | 1.46s | 11.61s | 13.92s |
| bi5 | 8.4 | 0.8 | 1.5 |
| bi6 | 20.2 | 20.3 | 19.8 |
| bi7 | 8.5 | 0.9 | 2.0 |
| bi8 | 153.8 | 544.4 | 592.2 |
| bi9 | 154.0 | 503.2 | 1.45s |
| bi10 | 529.0 | 22.3 | 17.6 |
| bi11 | 12.2 | 190.4 | 143.3 |
| bi12 | 48.5 | 637.7 | 612.3 |
| bi13 | 25.2 | 49.1 | 86.8 |
| bi14 | 56.6 | 48.7 | 56.1 |
| bi15 | error | error | error |
| bi16 | 37.9 | 66.6 | 104.0 |
| bi17 | 11.6 | 117.1 | 145.1 |
| bi18 | 19.6 | 94.4 | 138.7 |
| bi19 | error | error | error |
| bi20 | error | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (17) | 0.57× (17) | 0.46× (17) |

## snb-sf0.1 — snb-interactive

| query | neo4j-community | relate | relate-bolt |
|---|---:|---:|---:|
| ic1 | 11.8 | 2.6 | 16.5 |
| ic2 | 35.4 | 59.9 | 67.6 |
| ic3 | 154.3 | 397.8 | 860.2 |
| ic4 | 33.5 | 63.2 | 191.0 |
| ic5 | 387.9 | 595.9 | 2.13s |
| ic6 | 91.0 | 393.3 | 1.26s |
| ic7 | 10.8 | 7.8 | 32.7 |
| ic8 | 4.9 | 3.1 | 13.1 |
| ic9 | 123.6 | 272.9 | 820.1 |
| is1 | 1.4 | 0.1 | 6.0 |
| is2 | 4.2 | 2.4 | 15.3 |
| is3 | 4.1 | 0.9 | 16.5 |
| is4 | 2.3 | 0.1 | 4.4 |
| is5 | 2.8 | 0.1 | 12.3 |
| is6 | 3.1 | 0.2 | 1.2 |
| is7 | 2.8 | 1.4 | 12.9 |
| ic10 | 32.0 | 193.7 | 529.3 |
| ic11 | 12.4 | 17.0 | 20.1 |
| ic12 | 134.5 | 262.6 | 298.2 |
| ic13 | 2.4 | 0.3 | 0.3 |
| ic14 | 57.8 | 118.4 | 155.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (21) | 1.74× (21) | 0.34× (21) |

## finbench-sf0.1 — custom/math

| query | neo4j-community | relate | relate-bolt |
|---|---:|---:|---:|
| m5 | 650.4 | 465.2 | 210.5 |
| m6 | n/i | n/i | n/i |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 1.40× (1) | 3.09× (1) |

## finbench-sf0.1 — finbench

| query | neo4j-community | relate | relate-bolt |
|---|---:|---:|---:|
| tcr1 | 18.9 | 3.3 | 1.9 |
| tcr2 | 29.7 | 912.0 | 926.6 |
| tcr3 | 40.8 | 0.3 | 0.6 |
| tcr4 | 20.0 | 0.5 | 0.7 |
| tcr5 | 16.9 | 3.2 | 3.3 |
| tcr6 | 23.3 | 1.2 | 1.2 |
| tcr7 | 13.2 | 0.6 | 1.0 |
| tcr8 | 12.8 | 1.9 | 2.0 |
| tcr9 | 10.0 | 0.7 | 1.1 |
| tsr1 | 8.5 | 0.1 | 0.6 |
| tsr2 | 26.0 | 1.7 | 2.6 |
| tsr3 | 22.9 | 1.6 | 1.3 |
| tsr4 | 15.0 | 1.5 | 1.5 |
| tsr5 | 9.0 | 1.1 | 1.8 |
| tsr6 | 13.8 | 1.3 | 1.9 |
| tcr10 | 44.0 | 1.5 | 1.1 |
| tcr11 | 30.6 | 1.0 | 1.0 |
| tcr12 | 18.6 | 0.8 | 0.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (18) | 12.62× (18) | 10.24× (18) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| lsqb-sf0.1 | neo4j-community | lsqb/q7 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.MemoryPoolOutOfMemoryErro |
| snb-sf0.1 | neo4j-community | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.graph.drop` registered for this database instance. Please ensure you've spelled the proce |
| snb-sf0.1 | neo4j-community | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
| snb-sf0.1 | neo4j-community | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
| snb-sf0.1 | relate | snb-bi/bi15 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.graph.drop |
| snb-sf0.1 | relate | snb-bi/bi19 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf0.1 | relate | snb-bi/bi20 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf0.1 | relate-bolt | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: syntax error: ProcedureNotFound: gds.graph.drop |
| snb-sf0.1 | relate-bolt | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf0.1 | relate-bolt | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
