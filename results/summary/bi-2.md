# Run `bi-2`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1}, 'timeout_s': 120.0, 'measure_budget_s': 300.0, 'drop_caches': False}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'lance-csr': '0.20.0', 'relate': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `n/i` = not implemented for that engine.

## snb-sf0.1 — snb-bi

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| bi1 | 94.7 | error | n/i | error | 175.1 |
| bi2 | 11.9 | error | n/i | error | 30.2 |
| bi3 | 52.6 | error | n/i | error | ~~53.3~~ ✗ |
| bi4 | 5.94s | error | n/i | error | ~~14525.5~~ ✗ |
| bi5 | 16.4 | error | n/i | error | ~~0.8~~ ✗ |
| bi6 | 43.4 | error | n/i | error | ~~24.3~~ ✗ |
| bi7 | 24.2 | error | n/i | error | 1.5 |
| bi8 | 296.5 | error | n/i | error | ~~721.0~~ ✗ |
| bi9 | 284.1 | error | n/i | error | ~~522.1~~ ✗ |
| bi10 | 4.4 | error | n/i | error | ~~16.7~~ ✗ |
| bi11 | 25.5 | 10.7 | n/i | error | 154.9 |
| bi12 | 50.9 | error | n/i | error | 654.5 |
| bi13 | 25.9 | error | n/i | error | ~~54.0~~ ✗ |
| bi14 | 58.6 | error | n/i | error | ~~53.6~~ ✗ |
| bi15 | error | error | n/i | error | error |
| bi16 | 46.8 | error | n/i | error | 71.3 |
| bi17 | 13.3 | error | n/i | error | 121.2 |
| bi18 | 25.5 | ~~15.1~~ ✗ | n/i | error | ~~103.8~~ ✗ |
| bi19 | error | error | n/i | error | error |
| bi20 | error | error | n/i | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (17) | 2.37× (1) | – | – | 0.44× (7) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | neo4j-community | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.graph.drop` registered for this database instance. Please ensure you've spelled the proce |
| snb-sf0.1 | neo4j-community | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
| snb-sf0.1 | neo4j-community | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
| snb-sf0.1 | ladybug | snb-bi/bi1 | error | RuntimeError: Parser exception: mismatched input ':' expecting {CALL, CREATE, DELETE, DETACH, LOAD, MATCH, MERGE, OPTIONAL, RETURN, SET, UNWIND, WITH, SP} (line: 19, offset: 9) "  message:Comment AS i |
| snb-sf0.1 | ladybug | snb-bi/bi10 | error | RuntimeError: Parser exception: Invalid input <MATCH (startPerson:Person {id: $personId}) MATCH p = ANY>: expected rule oC_SingleQuery (line: 16, offset: 10) "MATCH p = ANY SHORTEST (startPerson)-[:KN |
| snb-sf0.1 | ladybug | snb-bi/bi12 | error | RuntimeError: Binder exception: Table Message does not exist. |
| snb-sf0.1 | ladybug | snb-bi/bi13 | error | RuntimeError: Binder exception: Table Message does not exist. |
| snb-sf0.1 | ladybug | snb-bi/bi14 | error | RuntimeError: Binder exception: Table Message does not exist. |
| snb-sf0.1 | ladybug | snb-bi/bi15 | error | RuntimeError: Parser exception: Invalid input <CALL gds.>: expected rule oC_Statement (line: 11, offset: 8) "CALL gds.graph.drop('bi15', false)"          ^ |
| snb-sf0.1 | ladybug | snb-bi/bi16 | error | RuntimeError: Parser exception: Invalid input <CALL {>: expected rule oC_MultiPartQuery (line: 17, offset: 5) "CALL {"       ^ |
| snb-sf0.1 | ladybug | snb-bi/bi17 | error | RuntimeError: Parser exception: Invalid input <MATCH   (tag:Tag {name: $tag}),   (person1:Person)<-[:HAS_CREATOR]-(message1:Message)-[:REPLY_OF*0..]->(post1:Post)<-[:CONTAINER_OF]-(forum1:Forum),   (m |
| snb-sf0.1 | ladybug | snb-bi/bi18 | ok | mismatch vs neo4j-community: b0: row 0: (10, 4398046511934, 4398046512360) vs (10, '4398046511934', '4398046512360') |
| snb-sf0.1 | ladybug | snb-bi/bi19 | error | RuntimeError: Parser exception: Invalid input <MATCH   (person1:Person)-[:IS_LOCATED_IN]->(city1:City {id: $city1Id}),   (person2:Person)-[:IS_LOCATED_IN]->(city2:City {id: $city2Id}) CALL gds.>: expe |
| snb-sf0.1 | ladybug | snb-bi/bi2 | error | RuntimeError: Binder exception: Table Message does not exist. |
| snb-sf0.1 | ladybug | snb-bi/bi20 | error | RuntimeError: Parser exception: Invalid input <MATCH   (company:Company {name: $company})<-[:WORK_AT]-(person1:Person),   (person2:Person {id: $person2Id}) CALL gds.>: expected rule oC_SingleQuery (li |
| snb-sf0.1 | ladybug | snb-bi/bi3 | error | RuntimeError: Binder exception: Table Message does not exist. |
| snb-sf0.1 | ladybug | snb-bi/bi4 | error | RuntimeError: Parser exception: Invalid input <CALL {>: expected rule oC_MultiPartQuery (line: 14, offset: 5) "CALL {"       ^ |
| snb-sf0.1 | ladybug | snb-bi/bi5 | error | RuntimeError: Binder exception: Table Message does not exist. |
| snb-sf0.1 | ladybug | snb-bi/bi6 | error | RuntimeError: Binder exception: Table Message does not exist. |
| snb-sf0.1 | ladybug | snb-bi/bi7 | error | RuntimeError: Binder exception: Table Message does not exist. |
| snb-sf0.1 | ladybug | snb-bi/bi8 | error | RuntimeError: Parser exception: Invalid input <100 * size([(tag)<-[interest:HAS_INTEREST]-(person) \| interest]) + size([(tag)<-[:HAS_TAG]-(message:Message)-[:HAS_CREATOR]->(person) WHERE>: expected r |
| snb-sf0.1 | ladybug | snb-bi/bi9 | error | RuntimeError: Binder exception: Table Message does not exist. |
| snb-sf0.1 | lance-csr | snb-bi/bi1 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | lance-csr | snb-bi/bi10 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | lance-csr | snb-bi/bi11 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | lance-csr | snb-bi/bi12 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | lance-csr | snb-bi/bi13 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | lance-csr | snb-bi/bi14 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | lance-csr | snb-bi/bi15 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 11, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf0.1 | lance-csr | snb-bi/bi16 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 17, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf0.1 | lance-csr | snb-bi/bi17 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | lance-csr | snb-bi/bi18 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | lance-csr | snb-bi/bi19 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 9, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf0.1 | lance-csr | snb-bi/bi2 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | lance-csr | snb-bi/bi20 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 9, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf0.1 | lance-csr | snb-bi/bi3 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | lance-csr | snb-bi/bi4 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 14, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf0.1 | lance-csr | snb-bi/bi5 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | lance-csr | snb-bi/bi6 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | lance-csr | snb-bi/bi7 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | lance-csr | snb-bi/bi8 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | lance-csr | snb-bi/bi9 | error | ValueError: Cypher syntax error at line 1, column 1: expected 'OPTIONAL', 'MATCH', 'UNWIND', 'WHERE', 'WITH' or 'RETURN', found '/' |
| snb-sf0.1 | relate | snb-bi/bi10 | ok | mismatch vs neo4j-community: b1: columns differ: ['expertcandidateperson.id', 'messagecount', 'tag.name'] vs [] |
| snb-sf0.1 | relate | snb-bi/bi13 | ok | mismatch vs neo4j-community: b0: row 0: (0, 13194139533664, 0, 0) vs (0, '13194139533664', 0, 0) |
| snb-sf0.1 | relate | snb-bi/bi14 | ok | mismatch vs neo4j-community: b0: row 0: ('Belo_Horizonte', 4398046511595, 6597069768129, 16) vs ('Belo_Horizonte', '4398046511595', '6597069768129', 16) |
| snb-sf0.1 | relate | snb-bi/bi15 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.graph.drop |
| snb-sf0.1 | relate | snb-bi/bi18 | ok | mismatch vs neo4j-community: b0: row 0: (10, 4398046511934, 4398046512360) vs (10, '4398046511934', '4398046512360') |
| snb-sf0.1 | relate | snb-bi/bi19 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf0.1 | relate | snb-bi/bi20 | error | RelateNativeError: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf0.1 | relate | snb-bi/bi3 | ok | mismatch vs neo4j-community: b0: row 0: ('2010-03-26T00:24:35.432000', 68719478728, 'Wall of Priyanka Reddy', 12, 2199023255824) vs ('2010-03-26T00:24:35.432000', '68719478728', 'Wall of Priyanka Redd |
| snb-sf0.1 | relate | snb-bi/bi4 | ok | mismatch vs neo4j-community: b0: row 0: (104, '2011-05-17T14:20:14.915000', 'Rahul', 17592186045627, 'Singh') vs (104, '2011-05-17T14:20:14.915000', 'Rahul', '17592186045627', 'Singh') |
| snb-sf0.1 | relate | snb-bi/bi5 | ok | mismatch vs neo4j-community: b0: row 0: (0, 1, 10995116277916, 1, 3) vs (0, 1, '10995116277916', 1, 3) |
| snb-sf0.1 | relate | snb-bi/bi6 | ok | mismatch vs neo4j-community: b0: row 0: (0, 10995116278996) vs (0, '10995116278996') |
| snb-sf0.1 | relate | snb-bi/bi8 | ok | mismatch vs neo4j-community: b0: row 0: (0, 10995116279270, 100) vs (0, '10995116279270', 100) |
| snb-sf0.1 | relate | snb-bi/bi9 | ok | mismatch vs neo4j-community: b0: row 0: (101, 'A.', 21990232556763, 'Khan', 72) vs (101, 'A.', '21990232556763', 'Khan', 72) |
