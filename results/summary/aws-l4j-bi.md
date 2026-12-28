# Run `aws-l4j-bi`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug4j': '0.1.0 (7ec36e8)', 'ladybug4j-bolt': '0.1.0 (7ec36e8)'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — snb-bi

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| bi1 | 115.4 | error | error |
| bi2 | 8.4 | error | error |
| bi3 | 43.6 | 235.5 | 238.6 |
| bi4 | 4.31s | error | error |
| bi5 | 4.7 | 23.0 | error |
| bi6 | 14.2 | 17.3 | 17.3 |
| bi7 | 5.2 | 15.6 | 15.3 |
| bi8 | 146.8 | error | error |
| bi9 | 160.0 | 68.5 | 67.2 |
| bi10 | 635.5 | 131.2 | 128.4 |
| bi11 | 11.6 | error | error |
| bi12 | 54.3 | error | error |
| bi13 | 24.4 | error | error |
| bi14 | 61.8 | error | error |
| bi15 | error | error | error |
| bi16 | 40.0 | error | error |
| bi17 | 9.2 | 736.8 | 730.4 |
| bi18 | 17.8 | 54.0 | 55.1 |
| bi19 | error | error | error |
| bi20 | error | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (17) | 0.38× (8) | 0.42× (7) |

## snb-sf1 — snb-bi

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| bi1 | 939.6 | error | error |
| bi2 | 187.2 | error | error |
| bi3 | 398.4 | 613.9 | 533.4 |
| bi4 | 36.79s | error | error |
| bi5 | 6.2 | 100.0 | error |
| bi6 | 675.1 | 146.5 | 136.7 |
| bi7 | 13.1 | 50.2 | 47.1 |
| bi8 | 5.78s | error | error |
| bi9 | 1.16s | 429.2 | 465.7 |
| bi10 | 12.76s | 148.5 | 150.9 |
| bi11 | 513.9 | error | error |
| bi12 | 466.9 | error | error |
| bi13 | 231.1 | error | error |
| bi14 | 844.6 | error | error |
| bi15 | error | error | error |
| bi16 | 1.82s | error | error |
| bi17 | 13.5 | 2.48s | 2.43s |
| bi18 | 151.8 | 266.3 | 255.5 |
| bi19 | error | error | error |
| bi20 | error | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (17) | 0.66× (8) | 0.95× (7) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | neo4j-community | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.graph.drop` registered for this database instance. Please ensure you've spelled the proce |
| snb-sf0.1 | neo4j-community | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
| snb-sf0.1 | neo4j-community | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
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
| snb-sf1 | neo4j-community | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.graph.drop` registered for this database instance. Please ensure you've spelled the proce |
| snb-sf1 | neo4j-community | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
| snb-sf1 | neo4j-community | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
| snb-sf1 | ladybug4j | snb-bi/bi1 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function LABEL is not implemented |
| snb-sf1 | ladybug4j | snb-bi/bi11 | error | Ladybug4jError: LBJ-client-internal: io.github.semyonsinchenko.ladybug4j.planner.PlannerInvariantException: PLANNER_OUTPUT checkpoint, operator #3 FILTER: consumes LESS_THAN(_11_b.id,_22_c.id) outside |
| snb-sf1 | ladybug4j | snb-bi/bi12 | error | UnsupportedFeatureError: LBJ-binder-unsupported-patterns: unsupported feature: binder.UnsupportedPatterns (LBJ-binder-unsupported-patterns): recursive relationship  in OPTIONAL MATCH SourceSpan[startO |
| snb-sf1 | ladybug4j | snb-bi/bi13 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is not implemented |
| snb-sf1 | ladybug4j | snb-bi/bi14 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is not implemented |
| snb-sf1 | ladybug4j | snb-bi/bi15 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf1 | ladybug4j | snb-bi/bi16 | error | Ladybug4jError: LBJ-processor-hash-join: unsupported feature: processor.HashJoin (LBJ-processor-hash-join): HASH_JOIN key tag.name is not a node internal ID |
| snb-sf1 | ladybug4j | snb-bi/bi19 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) |
| snb-sf1 | ladybug4j | snb-bi/bi2 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ABS is not implemented |
| snb-sf1 | ladybug4j | snb-bi/bi20 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule o |
| snb-sf1 | ladybug4j | snb-bi/bi4 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function STRUCT_EXTRACT over NODE: forum |
| snb-sf1 | ladybug4j | snb-bi/bi8 | error | UnsupportedFeatureError: LBJ-function-unsupported-builtin: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is not implemented |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function LABEL is not |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi11 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: io.github.semyonsinchenko.ladybug4j.planner.PlannerInvariantException: PLANNER_OUTPUT checkpoint, operator #3 FILTER: consumes LESS_THA |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi12 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedPatterns (LBJ-binder-unsupported-patterns): recursive relationship  in OPTIONAL MAT |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi13 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is n |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi14 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is n |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"       |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi16 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: processor.HashJoin (LBJ-processor-hash-join): HASH_JOIN key tag.name is not a node internal ID |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function ABS is not i |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi4 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function STRUCT_EXTRA |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi5 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'replyCount' has type INT128, which has values out |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi8 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: function.UnsupportedBuiltin (LBJ-function-unsupported-builtin): native built-in function COLLECT is n |
