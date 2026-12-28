# Run `l4j-dev2`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1, 'budget_s': 5.0}, 'timeout_s': 120.0, 'measure_budget_s': 5.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug4j': '0.1.0 (7ec36e8)', 'ladybug4j-bolt': '0.1.0 (7ec36e8)'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| b1 | 122.9 | 155.2 | 193.3 |
| b2 | 250.3 | error | error |
| b3 | 121.6 | 125.4 | 151.3 |
| b4 | 199.7 | error | error |
| b5 | 32.3 | 274.6 | 355.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.45× (3) | 0.36× (3) |

## snb-sf0.1 — custom/degrees

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| d1 | 20.6 | 65.4 | 66.0 |
| d2 | 85.6 | 216.5 | 277.5 |
| d3 | 348.2 | 666.5 | 781.4 |
| d4 | 233.2 | 555.6 | error |
| d5 | 115.3 | 121.4 | 84.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.48× (5) | 0.49× (4) |

## snb-sf0.1 — custom/extend

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| e1 | 6.7 | 55.0 | 18.1 |
| e2 | 6.2 | 43.8 | 32.3 |
| e3 | 7.0 | 87.4 | 59.3 |
| e4 | 6.7 | 51.8 | 32.9 |
| e5 | 20.7 | 119.8 | 77.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.13× (5) | 0.21× (5) |

## snb-sf0.1 — custom/fanout

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| f1 | 131.8 | 135.3 | error |
| f2 | 99.1 | 45.6 | 38.9 |
| f3 | 50.2 | 64.7 | 49.8 |
| f4 | 15.3 | 45.6 | 34.5 |
| f5 | 16.9 | 19.0 | 17.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 0.87× (5) | 1.02× (4) |

## snb-sf0.1 — custom/histogram

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| h1 | 27.6 | 93.6 | 96.6 |
| h2 | 176.3 | 84.7 | 86.8 |
| h3 | 191.2 | 60.6 | 45.2 |
| h4 | 308.4 | 52.4 | 68.5 |
| h5 | 43.6 | 92.7 | 40.2 |
| h6 | 44.6 | 80.7 | 47.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 1.20× (6) | 1.50× (6) |

## snb-sf0.1 — custom/math

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| m1 | 94.3 | 93.0 | error |
| m2 | 214.9 | error | error |
| m3 | 201.0 | error | error |
| m4 | 109.7 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 1.01× (1) | – |

## snb-sf0.1 — custom/sparse

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| p1 | 163.3 | 41.7 | 42.3 |
| p2 | 64.4 | 22.7 | 20.4 |
| p3 | 78.2 | 33.9 | 17.8 |
| p4 | 79.3 | 38.5 | 18.4 |
| p5 | 869.5 | 66.9 | 35.2 |
| p6 | 659.9 | 40.0 | 14.7 |
| p7 | 693.4 | 40.8 | 12.3 |
| p8 | 714.5 | 29.7 | 11.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 6.81× (8) | 13.15× (8) |

## snb-sf0.1 — custom/strings

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| s1 | 241.3 | 634.8 | 465.3 |
| s2 | 281.9 | 749.2 | 652.3 |
| s3 | 141.0 | 562.2 | 328.4 |
| s4 | 25.9 | 72.2 | 51.3 |
| s5 | 67.6 | ~~153.6~~ ✗ | error |
| s6 | 15.8 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 0.34× (4) | 0.47× (4) |

## snb-sf0.1 — custom/triangles

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| t1 | 365.0 | 193.4 | 127.7 |
| t2 | 676.2 | 150.1 | 81.9 |
| t3 | 141.4 | 299.4 | 179.7 |
| t4 | 415.9 | 85.2 | 37.6 |
| t5 | 953.5 | 312.9 | 219.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 2.27× (5) | 3.89× (5) |

## snb-sf0.1 — snb-bi

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| bi1 | 115.7 | error | error |
| bi2 | 10.5 | error | error |
| bi3 | 45.2 | 544.6 | 599.1 |
| bi4 | 3.29s | error | error |
| bi5 | 7.5 | 140.6 | error |
| bi6 | 18.7 | 129.1 | 118.2 |
| bi7 | 9.9 | 91.0 | 85.9 |
| bi8 | 137.7 | error | error |
| bi9 | 130.4 | 285.5 | 269.1 |
| bi10 | 511.7 | 352.2 | 270.8 |
| bi11 | 14.2 | error | error |
| bi12 | 57.8 | error | error |
| bi13 | 24.5 | error | error |
| bi14 | 50.5 | error | error |
| bi15 | error | error | error |
| bi16 | 54.2 | error | error |
| bi17 | 11.0 | 2.33s | 1.76s |
| bi18 | 30.4 | 212.1 | 161.0 |
| bi19 | error | error | error |
| bi20 | error | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (17) | 0.12× (8) | 0.15× (7) |

## snb-sf0.1 — snb-interactive

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| ic1 | 9.5 | error | error |
| ic2 | 30.7 | error | error |
| ic3 | 124.0 | error | error |
| ic4 | 32.4 | 111.9 | error |
| ic5 | 357.4 | error | error |
| ic6 | 89.3 | error | error |
| ic7 | 11.7 | error | error |
| ic8 | 4.9 | 31.6 | 45.2 |
| ic9 | 114.5 | error | error |
| is1 | 1.9 | 15.5 | 12.0 |
| is2 | 2.8 | error | error |
| is3 | 5.8 | error | error |
| is4 | 1.9 | error | error |
| is5 | 1.8 | 15.7 | 16.0 |
| is6 | 1.4 | 35.7 | 40.5 |
| is7 | 3.4 | error | error |
| ic10 | 39.0 | error | error |
| ic11 | 11.8 | 51.5 | 44.3 |
| ic12 | 130.2 | error | error |
| ic13 | 3.6 | error | error |
| ic14 | 47.9 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (21) | 0.13× (6) | 0.11× (5) |

## snb-sf0.1 — spill/agg

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| a1 | 1.74s | n/s | n/s |
| a2 | 1.74s | n/s | n/s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | – | – |

## snb-sf0.1 — spill/join

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| j1 | 5.65s | n/s | n/s |
| j2 | 2.34s | n/s | n/s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | – | – |

## snb-sf0.1 — spill/planner

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| pl1 | 2.25s | n/s | n/s |
| pl2 | 304.9 | n/s | n/s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | – | – |

## snb-sf0.1 — spill/sort

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| so1 | 3.61s | n/s | n/s |
| so2 | 1.53s | n/s | n/s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | – | – |

## finbench-sf0.1 — custom/math

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| m5 | 622.9 | 301.8 | 401.0 |
| m6 | n/i | 194.7 ? | 199.1 ? |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 2.06× (1) | 1.55× (1) |

## finbench-sf0.1 — finbench

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| tcr1 | 12.8 | error | error |
| tcr2 | 8.0 | error | error |
| tcr3 | 8.5 | error | error |
| tcr4 | 6.8 | error | error |
| tcr5 | 8.2 | error | error |
| tcr6 | 9.3 | error | error |
| tcr7 | 14.7 | error | error |
| tcr8 | 10.4 | error | error |
| tcr9 | 8.9 | error | error |
| tsr1 | 8.2 | 20.5 | 19.7 |
| tsr2 | 17.7 | error | error |
| tsr3 | 11.2 | error | error |
| tsr4 | 15.9 | error | error |
| tsr5 | 9.8 | error | error |
| tsr6 | 10.6 | 34.0 | 37.3 |
| tcr10 | 15.1 | error | error |
| tcr11 | 12.1 | error | error |
| tcr12 | 8.7 | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (18) | 0.35× (2) | 0.34× (2) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | neo4j-community | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.graph.drop` registered for this database instance. Please ensure you've spelled the proce |
| snb-sf0.1 | neo4j-community | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
| snb-sf0.1 | neo4j-community | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
| snb-sf0.1 | ladybug4j | custom/boolean/b2 | error | UnsupportedFeatureError: LBJ-binder-unsupported-expressions: unsupported feature: binder.UnsupportedExpressions (LBJ-binder-unsupported-expressions): XOR operator: p.gender = c.gender XOR p.browserUse |
| snb-sf0.1 | ladybug4j | custom/boolean/b4 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COALESCE is not implemented |
| snb-sf0.1 | ladybug4j | custom/math/m2 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function FLOOR is not implemented |
| snb-sf0.1 | ladybug4j | custom/math/m3 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function LN is not implemented |
| snb-sf0.1 | ladybug4j | custom/math/m4 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ABS is not implemented |
| snb-sf0.1 | ladybug4j | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 5: (1178, 'I', 1063, 107963) vs (1178, 'I', 1063, 107974) |
| snb-sf0.1 | ladybug4j | custom/strings/s6 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function +(STRING,STRING) -> STRING is n |
| snb-sf0.1 | ladybug4j | snb-bi/bi1 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function LABEL is not implemented |
| snb-sf0.1 | ladybug4j | snb-bi/bi11 | error | Ladybug4jError: LBJ-client-internal: io.github.semyonsinchenko.ladybug4j.planner.PlannerInvariantException: PLANNER_OUTPUT checkpoint, operator #3 FILTER: consumes LESS_THAN(_11_b.id,_22_c.id) outside |
| snb-sf0.1 | ladybug4j | snb-bi/bi12 | error | UnsupportedFeatureError: LBJ-binder-unsupported-patterns: unsupported feature: binder.UnsupportedPatterns (LBJ-binder-unsupported-patterns): recursive relationship  in OPTIONAL MATCH SourceSpan[startO |
| snb-sf0.1 | ladybug4j | snb-bi/bi13 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is not implemented |
| snb-sf0.1 | ladybug4j | snb-bi/bi14 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is not implemented |
| snb-sf0.1 | ladybug4j | snb-bi/bi15 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf0.1 | ladybug4j | snb-bi/bi16 | error | Ladybug4jError: LBJ-processor-hash-join: unsupported feature: processor.HashJoin (LBJ-processor-hash-join): HASH_JOIN key tag.name is not a node internal ID |
| snb-sf0.1 | ladybug4j | snb-bi/bi19 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) |
| snb-sf0.1 | ladybug4j | snb-bi/bi2 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ABS is not implemented |
| snb-sf0.1 | ladybug4j | snb-bi/bi20 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule o |
| snb-sf0.1 | ladybug4j | snb-bi/bi4 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function STRUCT_EXTRACT over NODE: forum |
| snb-sf0.1 | ladybug4j | snb-bi/bi8 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is not implemented |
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
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function LABEL is not |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi11 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: io.github.semyonsinchenko.ladybug4j.planner.PlannerInvariantException: PLANNER_OUTPUT checkpoint, operator #3 FILTER: consumes LESS_THA |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi12 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedPatterns (LBJ-binder-unsupported-patterns): recursive relationship  in OPTIONAL MAT |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi13 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is n |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi14 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is n |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"       |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi16 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: processor.HashJoin (LBJ-processor-hash-join): HASH_JOIN key tag.name is not a node internal ID |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ABS is not i |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi4 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function STRUCT_EXTRA |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi5 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'replyCount' has type INT128, which has values out |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi8 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is n |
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
