# Run `aws-all4-bi`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (86912b8, codegen interpreted)', 'ladybug4j-bolt': '0.1.0 (86912b8)', 'ladybug4j-eager': '0.1.0 (86912b8, codegen eager)', 'lance-csr': '0.20.0', 'neo4j-community': '2026.11.0', 'relate': '1.7.0', 'relate-bolt': '1.7.0'}
- Git: {'sha': '3e038b2500adda1a499e0c48b19bf91ba1deb17e', 'dirty': True}
- Merged from runs ['aws-l4j3-bi', 'aws-all2-bi'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — snb-bi

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| bi1 | 115.4 | 11.8 | 4.6 | 16.7 | 168.5 | 177.9 | 11.9 | 8.0 | error |
| bi2 | 8.4 | 11.6 | 6.5 | 33.7 | 21.2 | 21.6 | 8.4 | 8.7 | 8.9 |
| bi3 | 43.6 | 555.4 | 17.2 | 27.4 | 131.7 | 137.7 | 18.0 | 18.3 | 18.2 |
| bi4 | 4.31s | 4.18s | 22.4 | 295.2 | 12.65s | 12.63s | 134.1 | 151.7 | error |
| bi5 | 4.7 | 9.5 | 8.7 | 261.4 | 0.6 | 0.9 | 13.0 | 13.3 | 14.0 |
| bi6 | 14.2 | 12.8 | 9.9 | 575.8 | 20.9 | 21.4 | 11.8 | 12.0 | 12.0 |
| bi7 | 5.2 | 6.1 | 8.4 | 8.8 | 0.5 | 1.2 | 6.4 | 6.3 | 7.6 |
| bi8 | 146.8 | 42.7 | 7.5 | 630.7 | 620.2 | 597.7 | 18.8 | 19.0 | 18.4 |
| bi9 | 160.0 | 631.1 | 22.6 | 32.1 | 580.6 | 619.7 | 60.9 | 61.4 | 59.9 |
| bi10 | 635.5 | 7.1 | 8.2 | error | 15.8 | 16.1 | 8.2 | 7.9 | 11.1 |
| bi11 | 11.6 | 17.7 | 10.9 | 50.2 | 158.5 | 155.3 | 15.0 | 14.8 | 15.6 |
| bi12 | 54.3 | 3.06s | 18.8 | 46.5 | 703.1 | 717.2 | 24.4 | 26.3 | 23.5 |
| bi13 | 24.4 | 27.8 | 13.1 | 222.6 | 59.0 | 58.5 | 27.7 | 35.2 | 33.3 |
| bi14 | 61.8 | 75.7 | 29.5 | 1.96s | 51.3 | 51.4 | 57.2 | 58.8 | 61.9 |
| bi15 | error | error | n/i | error | error | error | error | error | error |
| bi16 | 40.0 | 12.4 | 11.8 | 264.7 | 72.1 | 70.8 | 9.9 | 9.2 | 8.5 |
| bi17 | 9.2 | 4.23s | 19.7 | error | 128.7 | 130.7 | 11.6 | 12.2 | 11.2 |
| bi18 | 17.8 | 16.5 | 86.5 | 24.7 | 103.7 | 100.6 | 16.6 | 17.0 | 16.5 |
| bi19 | error | error | n/i | error | error | error | error | error | error |
| bi20 | error | error | n/i | error | error | error | error | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (17) | 0.68× (17) | 3.17× (17) | 0.40× (15) | 0.58× (17) | 0.53× (17) | 2.37× (17) | 2.36× (17) | 1.74× (15) |

## snb-sf1 — snb-bi

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| bi1 | 939.6 | 38.1 | 5.9 | 52.1 | 1.49s | 1.52s | 11.4 | 11.4 | error |
| bi2 | 187.2 | 27.6 | 12.3 | 122.2 | 484.0 | 485.0 | 25.2 | 22.9 | 22.2 |
| bi3 | 398.4 | 4.58s | 43.1 | 169.7 | 1.62s | 1.64s | 285.6 | 301.3 | 284.8 |
| bi4 | 36.79s | 30.89s | 41.1 | 840.4 | error | error | 645.6 | 708.7 | error |
| bi5 | 6.2 | 13.6 | 17.7 | 12.82s | 3.7 | 4.4 | 86.7 | 90.7 | 87.7 |
| bi6 | 675.1 | 271.6 | 35.1 | 15.53s | 1.72s | 1.68s | 130.7 | 144.9 | 136.4 |
| bi7 | 13.1 | 12.6 | 13.8 | 10.1 | 6.1 | 6.5 | 39.4 | 40.3 | 40.6 |
| bi8 | 5.78s | 1.35s | 9.8 | 1.23s | 23.84s | 24.01s | 78.1 | 83.1 | 83.0 |
| bi9 | 1.16s | 4.45s | 91.9 | 217.0 | 5.98s | 6.10s | 399.3 | 417.8 | 403.5 |
| bi10 | 12.76s | 212.4 | 32.2 | error | 741.8 | 782.2 | 24.1 | 23.1 | 32.4 |
| bi11 | 513.9 | 47.2 | 20.9 | 190.9 | 8.55s | 8.67s | 41.3 | 38.6 | 41.6 |
| bi12 | 466.9 | 43.77s | 53.9 | 480.3 | 10.91s | 11.25s | 255.9 | 221.8 | 250.9 |
| bi13 | 231.1 | 104.0 | 30.5 | 792.0 | 692.4 | 692.4 | 229.5 | 255.6 | 218.3 |
| bi14 | 844.6 | 181.1 | 112.4 | 2.63s | 890.5 | 910.7 | 377.2 | 381.8 | 355.9 |
| bi15 | error | error | n/i | error | error | error | error | error | error |
| bi16 | 1.82s | 18.7 | 20.5 | 666.7 | 15.05s | 15.40s | 28.4 | 25.7 | 26.2 |
| bi17 | 13.5 | 184.12s | 100.0 | error | 54.87s | 54.41s | 62.1 | 62.7 | 61.7 |
| bi18 | 151.8 | 125.4 | 9.27s | 410.4 | 607.8 | 605.6 | 97.5 | 99.5 | 99.1 |
| bi19 | error | error | n/i | error | error | error | error | error | error |
| bi20 | error | error | n/i | error | error | error | error | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (17) | 1.17× (17) | 11.38× (17) | 0.95× (15) | 0.26× (16) | 0.25× (16) | 5.00× (17) | 4.96× (17) | 3.49× (15) |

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
| snb-sf0.1 | relate-bolt | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: syntax error: ProcedureNotFound: gds.graph.drop |
| snb-sf0.1 | relate-bolt | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf0.1 | relate-bolt | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf1 | relate-bolt | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: syntax error: ProcedureNotFound: gds.graph.drop |
| snb-sf1 | relate-bolt | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf1 | relate-bolt | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf1 | relate-bolt | snb-bi/bi4 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "This statement tried to build a single value of 2 |
| snb-sf0.1 | neo4j-community | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.graph.drop` registered for this database instance. Please ensure you've spelled the proce |
| snb-sf0.1 | neo4j-community | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
| snb-sf0.1 | neo4j-community | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
| snb-sf1 | neo4j-community | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.graph.drop` registered for this database instance. Please ensure you've spelled the proce |
| snb-sf1 | neo4j-community | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
| snb-sf1 | neo4j-community | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
| snb-sf0.1 | ladybug | snb-bi/bi15 | error | RuntimeError: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf0.1 | ladybug | snb-bi/bi19 | error | RuntimeError: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) CALL gds.>: expe |
| snb-sf0.1 | ladybug | snb-bi/bi20 | error | RuntimeError: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule oC_SingleQuery (li |
| snb-sf0.1 | lance-csr | snb-bi/bi10 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | lance-csr | snb-bi/bi15 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 11, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf0.1 | lance-csr | snb-bi/bi17 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | lance-csr | snb-bi/bi19 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 9, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf0.1 | lance-csr | snb-bi/bi20 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 9, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf0.1 | relate | snb-bi/bi15 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.graph.drop |
| snb-sf0.1 | relate | snb-bi/bi19 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf0.1 | relate | snb-bi/bi20 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf1 | ladybug | snb-bi/bi15 | error | RuntimeError: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf1 | ladybug | snb-bi/bi19 | error | RuntimeError: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) CALL gds.>: expe |
| snb-sf1 | ladybug | snb-bi/bi20 | error | RuntimeError: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule oC_SingleQuery (li |
| snb-sf1 | lance-csr | snb-bi/bi10 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf1 | lance-csr | snb-bi/bi15 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 11, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf1 | lance-csr | snb-bi/bi17 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf1 | lance-csr | snb-bi/bi19 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 9, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf1 | lance-csr | snb-bi/bi20 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 9, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf1 | relate | snb-bi/bi15 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.graph.drop |
| snb-sf1 | relate | snb-bi/bi19 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf1 | relate | snb-bi/bi20 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf1 | relate | snb-bi/bi4 | error | RelateNativeError: This statement tried to build a single value of 260 MB. This is a safety limit protecting against memory exhaustion (not a database limit) — build the value in smaller pieces, or ra |
