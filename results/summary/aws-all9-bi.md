# Run `aws-all9-bi`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (92c580d, codegen adaptive)', 'ladybug4j-bolt': '0.1.0 (92c580d)', 'lance-csr': '0.21.0', 'neo4j-community': '2026.11.0', 'neug': '0.4.1', 'relate': '1.7.0', 'relate-bolt': '1.7.0'}
- Git: {'sha': '5d57f6eed42e1e8592c70f7461acc979a9eedecc', 'dirty': True}
- Merged from runs ['aws-l4j4-bi', 'aws-all8-bi'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — snb-bi

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| bi1 | 115.4 | 11.8 | 4.6 | 16.6 | 168.5 | 177.9 | 11.9 | error | ~~42.7~~ ✗ |
| bi2 | 8.4 | 11.6 | 6.5 | 33.5 | 21.2 | 21.6 | 5.8 | 5.6 | error |
| bi3 | 43.6 | 555.4 | 17.2 | 27.4 | 131.7 | 137.7 | 11.3 | 11.5 | 2.9 |
| bi4 | 4.31s | 4.18s | 22.4 | 224.0 | 12.65s | 12.63s | 134.8 | error | error |
| bi5 | 4.7 | 9.5 | 8.7 | 253.5 | 0.6 | 0.9 | 3.8 | 3.6 | 0.1 |
| bi6 | 14.2 | 12.8 | 9.9 | 560.4 | 20.9 | 21.4 | 8.0 | 7.3 | 10.8 |
| bi7 | 5.2 | 6.1 | 8.4 | 8.8 | 0.5 | 1.2 | ~~98.6~~ ✗ | ~~98.6~~ ✗ | error |
| bi8 | 146.8 | 42.7 | 7.5 | 628.3 | 620.2 | 597.7 | 11.9 | 10.9 | error |
| bi9 | 160.0 | 631.1 | 22.6 | 32.4 | 580.6 | 619.7 | 48.1 | 47.8 | 44.8 |
| bi10 | 635.5 | 7.1 | 8.2 | n/i | 15.8 | 16.1 | 8.2 | 8.5 | error |
| bi11 | 11.6 | 17.7 | 10.9 | 50.0 | 158.5 | 155.3 | 12.9 | 12.1 | 4.9 |
| bi12 | 54.3 | 3.06s | 18.8 | 47.5 | 703.1 | 717.2 | 16.3 | 16.5 | 72.5 |
| bi13 | 24.4 | 27.8 | 13.1 | 225.2 | 59.0 | 58.5 | 31.1 | 28.2 | error |
| bi14 | 61.8 | 75.7 | 29.5 | 1.91s | 51.3 | 51.4 | 54.8 | 53.7 | error |
| bi15 | error | error | n/i | error | error | error | error | error | error |
| bi16 | 40.0 | 12.4 | 11.8 | 264.9 | 72.1 | 70.8 | 4.4 | 3.6 | 570.9 |
| bi17 | 9.2 | 4.23s | 19.7 | n/i | 128.7 | 130.7 | 11.6 | 11.0 | error |
| bi18 | 17.8 | 16.5 | 86.5 | 24.9 | 103.7 | 100.6 | 16.9 | 16.9 | 6.5 |
| bi19 | error | error | n/i | error | error | error | error | error | error |
| bi20 | error | error | n/i | error | error | error | error | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (17) | 0.68× (17) | 3.17× (17) | 0.41× (15) | 0.58× (17) | 0.53× (17) | 3.34× (16) | 2.76× (14) | 2.32× (8) |

## snb-sf1 — snb-bi

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| bi1 | 939.6 | 38.1 | 5.9 | 51.7 | 1.49s | 1.52s | 11.4 | error | ~~362.5~~ ✗ |
| bi2 | 187.2 | 27.6 | 12.3 | 127.7 | 484.0 | 485.0 | 15.7 | 14.7 | error |
| bi3 | 398.4 | 4.58s | 43.1 | 165.2 | 1.62s | 1.64s | 72.5 | 70.3 | 41.2 |
| bi4 | 36.79s | 30.89s | 41.1 | 823.3 | error | error | 636.6 | error | error |
| bi5 | 6.2 | 13.6 | 17.7 | 13.16s | 3.7 | 4.4 | 9.4 | 9.4 | 0.5 |
| bi6 | 675.1 | 271.6 | 35.1 | 15.55s | 1.72s | 1.68s | 111.4 | 107.2 | 358.1 |
| bi7 | 13.1 | 12.6 | 13.8 | 10.5 | 6.1 | 6.5 | ~~1009.5~~ ✗ | ~~1008.6~~ ✗ | error |
| bi8 | 5.78s | 1.35s | 9.8 | 1.21s | 23.84s | 24.01s | 42.7 | 60.0 | error |
| bi9 | 1.16s | 4.45s | 91.9 | 214.3 | 5.98s | 6.10s | 306.1 | 295.0 | 376.1 |
| bi10 | 12.76s | 212.4 | 32.2 | n/i | 741.8 | 782.2 | 24.2 | 34.6 | error |
| bi11 | 513.9 | 47.2 | 20.9 | 186.7 | 8.55s | 8.67s | 52.9 | 51.9 | 71.2 |
| bi12 | 466.9 | 43.77s | 53.9 | 484.7 | 10.91s | 11.25s | 116.2 | 110.9 | 1.18s |
| bi13 | 231.1 | 104.0 | 30.5 | 802.9 | 692.4 | 692.4 | 200.7 | 185.4 | error |
| bi14 | 844.6 | 181.1 | 112.4 | 2.32s | 890.5 | 910.7 | 381.2 | 355.7 | error |
| bi15 | error | error | n/i | error | error | error | error | error | error |
| bi16 | 1.82s | 18.7 | 20.5 | 665.2 | 15.05s | 15.40s | 17.9 | 16.8 | 5.01s |
| bi17 | 13.5 | 184.12s | 100.0 | n/i | 54.87s | 54.41s | 66.4 | 64.4 | error |
| bi18 | 151.8 | 125.4 | 9.27s | 413.6 | 607.8 | 605.6 | 99.5 | 96.8 | 187.3 |
| bi19 | error | error | n/i | error | error | error | error | error | error |
| bi20 | error | error | n/i | error | error | error | error | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (17) | 1.17× (17) | 11.38× (17) | 0.96× (15) | 0.26× (16) | 0.25× (16) | 8.69× (16) | 6.38× (14) | 2.20× (8) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | ladybug4j | snb-bi/bi15 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf0.1 | ladybug4j | snb-bi/bi19 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) |
| snb-sf0.1 | ladybug4j | snb-bi/bi20 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule o |
| snb-sf0.1 | ladybug4j | snb-bi/bi7 | ok | mismatch vs neo4j-community: b0: row 0: (143, 'Dusty_Springfield') vs (1, 'Abkhazia') |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi1 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"       |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi4 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi7 | ok | mismatch vs neo4j-community: b0: row 0: (143, 'Dusty_Springfield') vs (1, 'Abkhazia') |
| snb-sf1 | ladybug4j | snb-bi/bi15 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf1 | ladybug4j | snb-bi/bi19 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) |
| snb-sf1 | ladybug4j | snb-bi/bi20 | error | QueryError: LBJ-client-parser: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule o |
| snb-sf1 | ladybug4j | snb-bi/bi7 | ok | mismatch vs neo4j-community: b0: row 0: (11114, 'Augustine_of_Hippo') vs (10, 'Humayun') |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi1 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"       |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SyntaxError`: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi4 | error | BoltError: Neo4j error `Neo.DatabaseError.General.UnknownError`: java.lang.IllegalStateException: the result is in the bolt format, not in Arrow batches |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi7 | ok | mismatch vs neo4j-community: b0: row 0: (11114, 'Augustine_of_Hippo') vs (10, 'Humayun') |
| snb-sf0.1 | neug | snb-bi/bi1 | ok | mismatch vs neo4j-community: b0: row count 7 vs 6 |
| snb-sf0.1 | neug | snb-bi/bi10 | error | RuntimeError: Failed to execute query: // Q10. Experts in social circle // Requires the Neo4j APOC library // [lb4j edit] APOC is not installed: the two apoc.path.subgraphNodes calls (set // differenc |
| snb-sf0.1 | neug | snb-bi/bi13 | error | RuntimeError: Failed to execute query: // Q13. Zombies in a country /* :params { country: 'France', endDate: datetime('2013-01-01') } */ MATCH (country:Country {name: $country})<-[:IS_PART_OF]-(:City) |
| snb-sf0.1 | neug | snb-bi/bi14 | error | RuntimeError: Failed to execute query: // Q14. International dialog /* :params { country1: 'Chile', country2: 'Argentina' } */ MATCH   (country1:Country {name: $country1})<-[:IS_PART_OF]-(city1:City)< |
| snb-sf0.1 | neug | snb-bi/bi15 | error | RuntimeError: Failed to execute query: // Q15. Weighted interaction paths // Requires the Neo4j Graph Data Science library /* :params {     person1Id: 14,     person2Id: 16,     startDate: datetime('2 |
| snb-sf0.1 | neug | snb-bi/bi17 | error | RuntimeError: Failed to execute query: // Q17. Information propagation analysis // ladybug override: no undirected `<-[]->` syntax (HAS_MEMBER is Forum->Person) and no // relationship-isomorphic match |
| snb-sf0.1 | neug | snb-bi/bi19 | error | RuntimeError: Failed to execute query: // Q19. Interaction path between cities // Requires the Neo4j Graph Data Science library /* :params { city1Id: 669, city2Id: 648 } */ MATCH   (person1:Person)-[: |
| snb-sf0.1 | neug | snb-bi/bi2 | error | RuntimeError: Failed to execute query: // Q2. Tag evolution /* :params { date: datetime('2012-06-01'), tagClass: 'MusicalArtist' } */ MATCH (tag:Tag)-[:HAS_TYPE]->(:TagClass {name: $tagClass}) // wind |
| snb-sf0.1 | neug | snb-bi/bi20 | error | RuntimeError: Failed to execute query: // Q20. Recruitment // Requires the Neo4j Graph Data Science library /* :params { company: 'Falcon_Air', person2Id: 66 } */ MATCH   (company:Company {name: $comp |
| snb-sf0.1 | neug | snb-bi/bi4 | error | RuntimeError: Failed to execute query: // Q4. Top message creators in a country // ladybug override: no CALL { ... UNION ALL ... } subqueries. Rewritten with identical results: // top forums = top 100 |
| snb-sf0.1 | neug | snb-bi/bi7 | error | RuntimeError: Failed to execute query: // Q7. Related Topics /* :params { tag: 'Enrique_Iglesias' } */ MATCH   (tag:Tag {name: $tag})<-[:HAS_TAG]-(message:Post:Comment),   (message)<-[:REPLY_OF]-(comm |
| snb-sf0.1 | neug | snb-bi/bi8 | error | RuntimeError: Failed to execute query: // Q8. Central Person for a Tag /* :params { tag: 'Che_Guevara', startDate: datetime('2011-07-20'), endDate: datetime('2011-07-25') } */ MATCH (tag:Tag {name: $t |
| snb-sf1 | neug | snb-bi/bi1 | ok | mismatch vs neo4j-community: b0: row count 7 vs 6 |
| snb-sf1 | neug | snb-bi/bi10 | error | RuntimeError: Failed to execute query: // Q10. Experts in social circle // Requires the Neo4j APOC library // [lb4j edit] APOC is not installed: the two apoc.path.subgraphNodes calls (set // differenc |
| snb-sf1 | neug | snb-bi/bi13 | error | RuntimeError: Failed to execute query: // Q13. Zombies in a country /* :params { country: 'France', endDate: datetime('2013-01-01') } */ MATCH (country:Country {name: $country})<-[:IS_PART_OF]-(:City) |
| snb-sf1 | neug | snb-bi/bi14 | error | RuntimeError: Failed to execute query: // Q14. International dialog /* :params { country1: 'Chile', country2: 'Argentina' } */ MATCH   (country1:Country {name: $country1})<-[:IS_PART_OF]-(city1:City)< |
| snb-sf1 | neug | snb-bi/bi15 | error | RuntimeError: Failed to execute query: // Q15. Weighted interaction paths // Requires the Neo4j Graph Data Science library /* :params {     person1Id: 14,     person2Id: 16,     startDate: datetime('2 |
| snb-sf1 | neug | snb-bi/bi17 | error | RuntimeError: Failed to execute query: // Q17. Information propagation analysis // ladybug override: no undirected `<-[]->` syntax (HAS_MEMBER is Forum->Person) and no // relationship-isomorphic match |
| snb-sf1 | neug | snb-bi/bi19 | error | RuntimeError: Failed to execute query: // Q19. Interaction path between cities // Requires the Neo4j Graph Data Science library /* :params { city1Id: 669, city2Id: 648 } */ MATCH   (person1:Person)-[: |
| snb-sf1 | neug | snb-bi/bi2 | error | RuntimeError: Failed to execute query: // Q2. Tag evolution /* :params { date: datetime('2012-06-01'), tagClass: 'MusicalArtist' } */ MATCH (tag:Tag)-[:HAS_TYPE]->(:TagClass {name: $tagClass}) // wind |
| snb-sf1 | neug | snb-bi/bi20 | error | RuntimeError: Failed to execute query: // Q20. Recruitment // Requires the Neo4j Graph Data Science library /* :params { company: 'Falcon_Air', person2Id: 66 } */ MATCH   (company:Company {name: $comp |
| snb-sf1 | neug | snb-bi/bi4 | error | RuntimeError: Failed to execute query: // Q4. Top message creators in a country // ladybug override: no CALL { ... UNION ALL ... } subqueries. Rewritten with identical results: // top forums = top 100 |
| snb-sf1 | neug | snb-bi/bi7 | error | RuntimeError: Failed to execute query: // Q7. Related Topics /* :params { tag: 'Enrique_Iglesias' } */ MATCH   (tag:Tag {name: $tag})<-[:HAS_TAG]-(message:Post:Comment),   (message)<-[:REPLY_OF]-(comm |
| snb-sf1 | neug | snb-bi/bi8 | error | RuntimeError: Failed to execute query: // Q8. Central Person for a Tag /* :params { tag: 'Che_Guevara', startDate: datetime('2011-07-20'), endDate: datetime('2011-07-25') } */ MATCH (tag:Tag {name: $t |
| snb-sf0.1 | lance-csr | snb-bi/bi15 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 11, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf0.1 | lance-csr | snb-bi/bi19 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 9, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf0.1 | lance-csr | snb-bi/bi20 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 9, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf1 | lance-csr | snb-bi/bi15 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 11, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf1 | lance-csr | snb-bi/bi19 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 9, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf1 | lance-csr | snb-bi/bi20 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 9, column 1). lance-csr doesn't run CALL subqueries or procedures. |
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
| snb-sf0.1 | relate | snb-bi/bi15 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.graph.drop |
| snb-sf0.1 | relate | snb-bi/bi19 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf0.1 | relate | snb-bi/bi20 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf1 | ladybug | snb-bi/bi15 | error | RuntimeError: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf1 | ladybug | snb-bi/bi19 | error | RuntimeError: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) CALL gds.>: expe |
| snb-sf1 | ladybug | snb-bi/bi20 | error | RuntimeError: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule oC_SingleQuery (li |
| snb-sf1 | relate | snb-bi/bi15 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.graph.drop |
| snb-sf1 | relate | snb-bi/bi19 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf1 | relate | snb-bi/bi20 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf1 | relate | snb-bi/bi4 | error | RelateNativeError: This statement tried to build a single value of 260 MB. This is a safety limit protecting against memory exhaustion (not a database limit) — build the value in smaller pieces, or ra |
