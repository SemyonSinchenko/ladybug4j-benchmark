# Run `aws-l4j3-bi`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (86912b8, codegen interpreted)', 'ladybug4j-eager': '0.1.0 (86912b8, codegen eager)', 'ladybug4j-bolt': '0.1.0 (86912b8)'}
- Git: {'sha': '3e038b2500adda1a499e0c48b19bf91ba1deb17e', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — snb-bi

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| bi1 | 11.9 ? | 8.0 ? | error |
| bi2 | 8.4 ? | 8.7 ? | 8.9 ? |
| bi3 | 18.0 ? | 18.3 ? | 18.2 ? |
| bi4 | 134.1 ? | 151.7 ? | error |
| bi5 | 13.0 ? | 13.3 ? | 14.0 ? |
| bi6 | 11.8 ? | 12.0 ? | 12.0 ? |
| bi7 | 6.4 ? | 6.3 ? | 7.6 ? |
| bi8 | 18.8 ? | 19.0 ? | 18.4 ? |
| bi9 | 60.9 ? | 61.4 ? | 59.9 ? |
| bi10 | 8.2 ? | 7.9 ? | 11.1 ? |
| bi11 | 15.0 ? | 14.8 ? | 15.6 ? |
| bi12 | 24.4 ? | 26.3 ? | 23.5 ? |
| bi13 | 27.7 ? | 35.2 ? | 33.3 ? |
| bi14 | 57.2 ? | 58.8 ? | 61.9 ? |
| bi15 | error | error | error |
| bi16 | 9.9 ? | 9.2 ? | 8.5 ? |
| bi17 | 11.6 ? | 12.2 ? | 11.2 ? |
| bi18 | 16.6 ? | 17.0 ? | 16.5 ? |
| bi19 | error | error | error |
| bi20 | error | error | error |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — snb-bi

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| bi1 | 11.4 ? | 11.4 ? | error |
| bi2 | 25.2 ? | 22.9 ? | 22.2 ? |
| bi3 | 285.6 ? | 301.3 ? | 284.8 ? |
| bi4 | 645.6 ? | 708.7 ? | error |
| bi5 | 86.7 ? | 90.7 ? | 87.7 ? |
| bi6 | 130.7 ? | 144.9 ? | 136.4 ? |
| bi7 | 39.4 ? | 40.3 ? | 40.6 ? |
| bi8 | 78.1 ? | 83.1 ? | 83.0 ? |
| bi9 | 399.3 ? | 417.8 ? | 403.5 ? |
| bi10 | 24.1 ? | 23.1 ? | 32.4 ? |
| bi11 | 41.3 ? | 38.6 ? | 41.6 ? |
| bi12 | 255.9 ? | 221.8 ? | 250.9 ? |
| bi13 | 229.5 ? | 255.6 ? | 218.3 ? |
| bi14 | 377.2 ? | 381.8 ? | 355.9 ? |
| bi15 | error | error | error |
| bi16 | 28.4 ? | 25.7 ? | 26.2 ? |
| bi17 | 62.1 ? | 62.7 ? | 61.7 ? |
| bi18 | 97.5 ? | 99.5 ? | 99.1 ? |
| bi19 | error | error | error |
| bi20 | error | error | error |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | ladybug4j | snb-bi/bi15 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf0.1 | ladybug4j | snb-bi/bi19 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) |
| snb-sf0.1 | ladybug4j | snb-bi/bi20 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule o |
| snb-sf0.1 | ladybug4j-eager | snb-bi/bi15 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf0.1 | ladybug4j-eager | snb-bi/bi19 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) |
| snb-sf0.1 | ladybug4j-eager | snb-bi/bi20 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule o |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi1 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"       |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi4 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
| snb-sf1 | ladybug4j | snb-bi/bi15 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf1 | ladybug4j | snb-bi/bi19 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) |
| snb-sf1 | ladybug4j | snb-bi/bi20 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule o |
| snb-sf1 | ladybug4j-eager | snb-bi/bi15 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf1 | ladybug4j-eager | snb-bi/bi19 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) |
| snb-sf1 | ladybug4j-eager | snb-bi/bi20 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule o |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi1 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"       |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi4 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
