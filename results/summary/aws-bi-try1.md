# Run `aws-bi-try1`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — snb-bi

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| bi1 | 112.6 | 11.8 | 4.6 | 16.7 | 168.5 |
| bi2 | 8.6 | 11.6 | 6.5 | 33.7 | 21.2 |
| bi3 | 44.3 | 555.4 | 17.2 | 27.4 | 131.7 |
| bi4 | 4.09s | 4.18s | 22.4 | 295.2 | 12.65s |
| bi5 | 4.8 | 9.5 | 8.7 | 261.4 | 0.6 |
| bi6 | 14.7 | 12.8 | 9.9 | 575.8 | 20.9 |
| bi7 | 5.3 | 6.1 | 8.4 | 8.8 | 0.5 |
| bi8 | 150.4 | 42.7 | 7.5 | 630.7 | 620.2 |
| bi9 | 161.4 | 631.1 | 22.6 | 32.1 | 580.6 |
| bi10 | 633.0 | 7.1 | 8.2 | error | 15.8 |
| bi11 | 11.6 | 17.7 | 10.9 | 50.2 | 158.5 |
| bi12 | 53.6 | 3.06s | 18.8 | 46.5 | 703.1 |
| bi13 | 25.0 | 27.8 | 13.1 | 222.6 | 59.0 |
| bi14 | 65.9 | 75.7 | 29.5 | 1.96s | 51.3 |
| bi15 | error | error | n/i | error | error |
| bi16 | 40.3 | 12.4 | 11.8 | 264.7 | 72.1 |
| bi17 | 9.3 | 4.23s | 19.7 | error | 128.7 |
| bi18 | 18.1 | 16.5 | 86.5 | 24.7 | 103.7 |
| bi19 | error | error | n/i | error | error |
| bi20 | error | error | n/i | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (17) | 0.68× (17) | 3.20× (17) | 0.41× (15) | 0.58× (17) |

## snb-sf1 — snb-bi

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| bi1 | 995.4 | 38.1 | 5.9 | 52.1 | 1.49s |
| bi2 | 193.5 | 27.6 | 12.3 | 122.2 | 484.0 |
| bi3 | 389.0 | 4.58s | 43.1 | 169.7 | 1.62s |
| bi4 | 34.21s | 30.89s | 41.1 | 840.4 | error |
| bi5 | 6.0 | 13.6 | 17.7 | 12.82s | 3.7 |
| bi6 | 682.8 | 271.6 | 35.1 | 15.53s | 1.72s |
| bi7 | 13.2 | 12.6 | 13.8 | 10.1 | 6.1 |
| bi8 | 5.86s | 1.35s | 9.8 | 1.23s | 23.84s |
| bi9 | 1.17s | 4.45s | 91.9 | 217.0 | 5.98s |
| bi10 | 12.66s | 212.4 | 32.2 | error | 741.8 |
| bi11 | 516.3 | 47.2 | 20.9 | 190.9 | 8.55s |
| bi12 | 477.9 | 43.77s | 53.9 | 480.3 | 10.91s |
| bi13 | 239.3 | 104.0 | 30.5 | 792.0 | 692.4 |
| bi14 | 877.5 | 181.1 | 112.4 | 2.63s | 890.5 |
| bi15 | error | error | n/i | error | error |
| bi16 | 1.77s | 18.7 | 20.5 | 666.7 | 15.05s |
| bi17 | 13.2 | 184.12s | 100.0 | error | 54.87s |
| bi18 | 152.4 | 125.4 | 9.27s | 410.4 | 607.8 |
| bi19 | error | error | n/i | error | error |
| bi20 | error | error | n/i | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (17) | 1.17× (17) | 11.41× (17) | 0.96× (15) | 0.26× (16) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | neo4j-community | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.graph.drop` registered for this database instance. Please ensure you've spelled the proce |
| snb-sf0.1 | neo4j-community | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
| snb-sf0.1 | neo4j-community | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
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
| snb-sf1 | neo4j-community | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.graph.drop` registered for this database instance. Please ensure you've spelled the proce |
| snb-sf1 | neo4j-community | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
| snb-sf1 | neo4j-community | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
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
