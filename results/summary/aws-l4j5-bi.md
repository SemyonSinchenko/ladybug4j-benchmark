# Run `aws-l4j5-bi`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (53a9826, codegen adaptive)', 'ladybug4j-bolt': '0.1.0 (53a9826)'}
- Git: {'sha': '5d57f6eed42e1e8592c70f7461acc979a9eedecc', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — snb-bi

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| bi1 | 13.5 ? | error |
| bi2 | 5.9 ? | 5.6 ? |
| bi3 | 11.3 ? | 10.9 ? |
| bi4 | 133.8 ? | error |
| bi5 | 3.8 ? | 3.6 ? |
| bi6 | 7.5 ? | 7.4 ? |
| bi7 | 6.5 ? | 7.4 ? |
| bi8 | 11.7 ? | 10.9 ? |
| bi9 | 46.8 ? | 47.2 ? |
| bi10 | 11.3 ? | 14.1 ? |
| bi11 | 15.7 ? | 14.8 ? |
| bi12 | 15.0 ? | 16.2 ? |
| bi13 | 24.5 ? | 27.7 ? |
| bi14 | 48.7 ? | 54.7 ? |
| bi15 | error | error |
| bi16 | 4.6 ? | 3.9 ? |
| bi17 | 12.3 ? | 11.0 ? |
| bi18 | 17.0 ? | 17.0 ? |
| bi19 | error | error |
| bi20 | error | error |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — snb-bi

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| bi1 | 12.0 ? | error |
| bi2 | 15.6 ? | 13.8 ? |
| bi3 | 83.3 ? | 74.1 ? |
| bi4 | 650.0 ? | error |
| bi5 | 9.9 ? | 9.3 ? |
| bi6 | 108.9 ? | 108.0 ? |
| bi7 | 41.8 ? | 41.4 ? |
| bi8 | 43.9 ? | 45.8 ? |
| bi9 | 293.7 ? | 288.7 ? |
| bi10 | 81.1 ? | 82.2 ? |
| bi11 | 48.6 ? | 51.2 ? |
| bi12 | 119.5 ? | 114.1 ? |
| bi13 | 172.1 ? | 189.6 ? |
| bi14 | 335.0 ? | 332.8 ? |
| bi15 | error | error |
| bi16 | 18.9 ? | 19.2 ? |
| bi17 | 70.7 ? | 64.3 ? |
| bi18 | 107.3 ? | 98.3 ? |
| bi19 | error | error |
| bi20 | error | error |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | ladybug4j | snb-bi/bi15 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf0.1 | ladybug4j | snb-bi/bi19 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) |
| snb-sf0.1 | ladybug4j | snb-bi/bi20 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule o |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi1 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"       |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi4 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
| snb-sf1 | ladybug4j | snb-bi/bi15 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf1 | ladybug4j | snb-bi/bi19 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) |
| snb-sf1 | ladybug4j | snb-bi/bi20 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule o |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi1 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"       |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi4 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
