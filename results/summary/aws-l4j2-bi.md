# Run `aws-l4j2-bi`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (2dc6e05, codegen interpreted)', 'ladybug4j-eager': '0.1.0 (2dc6e05, codegen eager)', 'ladybug4j-bolt': '0.1.0 (2dc6e05)'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — snb-bi

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| bi1 | 8.0 ? | 8.3 ? | 8.6 ? |
| bi2 | 10.1 ? | 9.3 ? | 8.8 ? |
| bi3 | 36.1 ? | 36.5 ? | 36.6 ? |
| bi4 | 672.7 ? | error | error |
| bi5 | 13.8 ? | 15.1 ? | 14.5 ? |
| bi6 | 11.8 ? | 12.8 ? | 12.6 ? |
| bi7 | 5.7 ? | 5.8 ? | 6.1 ? |
| bi8 | 19.0 ? | 19.7 ? | 18.5 ? |
| bi9 | 62.9 ? | 63.8 ? | 64.1 ? |
| bi10 | 8.0 ? | 8.6 ? | 7.8 ? |
| bi11 | 14.0 ? | 32.5 ? | 14.1 ? |
| bi12 | 210.6 ? | 209.2 ? | 224.5 ? |
| bi13 | 36.7 ? | 32.1 ? | 36.4 ? |
| bi14 | error | error | error |
| bi15 | error | error | error |
| bi16 | 9.9 ? | 11.2 ? | 9.1 ? |
| bi17 | 220.6 ? | 220.0 ? | 220.8 ? |
| bi18 | 31.4 ? | 32.5 ? | 32.1 ? |
| bi19 | error | error | error |
| bi20 | error | error | error |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## snb-sf1 — snb-bi

| query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|
| bi1 | 10.0 ? | 9.5 ? | 9.7 ? |
| bi2 | 22.4 ? | 23.3 ? | 23.2 ? |
| bi3 | 303.6 ? | 328.7 ? | 320.0 ? |
| bi4 | 5.17s ? | error | error |
| bi5 | 85.9 ? | 91.3 ? | 87.3 ? |
| bi6 | 133.3 ? | 140.5 ? | 140.6 ? |
| bi7 | 39.3 ? | 39.7 ? | 39.8 ? |
| bi8 | 78.0 ? | 76.4 ? | 86.7 ? |
| bi9 | 402.5 ? | 411.8 ? | 431.2 ? |
| bi10 | 24.8 ? | 33.2 ? | 25.8 ? |
| bi11 | 40.1 ? | 46.9 ? | 41.3 ? |
| bi12 | 3.05s ? | 3.10s ? | 3.03s ? |
| bi13 | 233.1 ? | 235.3 ? | 236.0 ? |
| bi14 | error | error | error |
| bi15 | error | error | error |
| bi16 | 28.7 ? | 29.9 ? | 27.0 ? |
| bi17 | 2.01s ? | 1.97s ? | 1.96s ? |
| bi18 | 202.0 ? | 195.7 ? | 190.3 ? |
| bi19 | error | error | error |
| bi20 | error | error | error |
| **speedup vs neo4j-community** (geomean, n) | – | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | ladybug4j | snb-bi/bi14 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 71 of pipeline 20 failed: java.lang.IllegalStateException: row 0 is outside the input's 0 rows |
| snb-sf0.1 | ladybug4j | snb-bi/bi15 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf0.1 | ladybug4j | snb-bi/bi19 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) |
| snb-sf0.1 | ladybug4j | snb-bi/bi20 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule o |
| snb-sf0.1 | ladybug4j-eager | snb-bi/bi14 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 71 of pipeline 20 failed: java.lang.IllegalStateException: row 0 is outside the input's 0 rows |
| snb-sf0.1 | ladybug4j-eager | snb-bi/bi15 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf0.1 | ladybug4j-eager | snb-bi/bi19 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) |
| snb-sf0.1 | ladybug4j-eager | snb-bi/bi20 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule o |
| snb-sf0.1 | ladybug4j-eager | snb-bi/bi4 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 78 of pipeline 17 failed: java.lang.IllegalStateException: key 0 row 0 is outside its view's 0 rows |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi14 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.DatabaseError.Statement.ExecutionFailed" }), Bol |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"       |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi4 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "LBJ-processor-execution-failed: operator 78 of pi |
| snb-sf1 | ladybug4j | snb-bi/bi14 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 71 of pipeline 20 failed: java.lang.IllegalStateException: row 0 is outside the input's 0 rows |
| snb-sf1 | ladybug4j | snb-bi/bi15 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf1 | ladybug4j | snb-bi/bi19 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) |
| snb-sf1 | ladybug4j | snb-bi/bi20 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule o |
| snb-sf1 | ladybug4j-eager | snb-bi/bi14 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 71 of pipeline 20 failed: java.lang.IllegalStateException: row 0 is outside the input's 0 rows |
| snb-sf1 | ladybug4j-eager | snb-bi/bi15 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf1 | ladybug4j-eager | snb-bi/bi19 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) |
| snb-sf1 | ladybug4j-eager | snb-bi/bi20 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule o |
| snb-sf1 | ladybug4j-eager | snb-bi/bi4 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 78 of pipeline 17 failed: java.lang.IllegalStateException: key 0 row 0 is outside its view's 0 rows |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi14 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "LBJ-processor-execution-failed: operator 71 of pi |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"       |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi4 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "LBJ-processor-execution-failed: operator 78 of pi |
