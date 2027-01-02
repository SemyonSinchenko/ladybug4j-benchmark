# Run `aws-l4j4-bi`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (92c580d, codegen adaptive)', 'ladybug4j-bolt': '0.1.0 (92c580d)'}
- Git: {'sha': '5d57f6eed42e1e8592c70f7461acc979a9eedecc', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — snb-bi

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| bi1 | 11.9 ? | error |
| bi2 | 5.8 ? | 5.6 ? |
| bi3 | 11.3 ? | 11.5 ? |
| bi4 | 134.8 ? | error |
| bi5 | 3.8 ? | 3.6 ? |
| bi6 | 8.0 ? | 7.3 ? |
| bi7 | 98.6 ? | 98.6 ? |
| bi8 | 11.9 ? | 10.9 ? |
| bi9 | 48.1 ? | 47.8 ? |
| bi10 | 8.2 ? | 8.5 ? |
| bi11 | 12.9 ? | 12.1 ? |
| bi12 | 16.3 ? | 16.5 ? |
| bi13 | 31.1 ? | 28.2 ? |
| bi14 | 54.8 ? | 53.7 ? |
| bi15 | error | error |
| bi16 | 4.4 ? | 3.6 ? |
| bi17 | 11.6 ? | 11.0 ? |
| bi18 | 16.9 ? | 16.9 ? |
| bi19 | error | error |
| bi20 | error | error |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — snb-bi

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| bi1 | 11.4 ? | error |
| bi2 | 15.7 ? | 14.7 ? |
| bi3 | 72.5 ? | 70.3 ? |
| bi4 | 636.6 ? | error |
| bi5 | 9.4 ? | 9.4 ? |
| bi6 | 111.4 ? | 107.2 ? |
| bi7 | 1.01s ? | 1.01s ? |
| bi8 | 42.7 ? | 60.0 ? |
| bi9 | 306.1 ? | 295.0 ? |
| bi10 | 24.2 ? | 34.6 ? |
| bi11 | 52.9 ? | 51.9 ? |
| bi12 | 116.2 ? | 110.9 ? |
| bi13 | 200.7 ? | 185.4 ? |
| bi14 | 381.2 ? | 355.7 ? |
| bi15 | error | error |
| bi16 | 17.9 ? | 16.8 ? |
| bi17 | 66.4 ? | 64.4 ? |
| bi18 | 99.5 ? | 96.8 ? |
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
