# Run `bi-4`

- Host: <!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
    <head>
        <meta content="text/html; charset=utf-8" http-equiv="Content-Type" />
        <meta http-equiv="X-UA-Compatible" content="IE=edge;chrome=1">
        <meta content="no-cache" http-equiv="Pragma" />
        <title>Waiting...</title>
        <script type="text/javascript">
            var pageName = '/';
            top.location.replace(pageName);
        </script>
    </head>
    <body></body>
</html> — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1}, 'timeout_s': 120.0, 'measure_budget_s': 300.0, 'drop_caches': False}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `n/i` = not implemented for that engine.

## snb-sf0.1 — snb-bi

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| bi1 | 100.9 | 11.9 | 4.2 | 19.6 | 156.9 |
| bi2 | 17.0 | 9.9 | 6.2 | 20.9 | 17.4 |
| bi3 | 70.7 | 543.4 | 13.4 | 22.7 | 102.7 |
| bi4 | 4.76s | 3.87s | 25.8 | 448.2 | 9.60s |
| bi5 | 11.9 | 4.5 | 9.4 | 143.3 | 0.9 |
| bi6 | 23.5 | 7.9 | 8.7 | 449.7 | 17.9 |
| bi7 | 8.4 | 13.7 | 6.8 | 6.4 | 0.8 |
| bi8 | 162.5 | 20.4 | 6.5 | 445.6 | 468.6 |
| bi9 | 133.2 | 577.2 | 25.0 | 73.2 | 431.2 |
| bi10 | 680.8 | 10.7 | 7.7 | error | 16.3 |
| bi11 | 28.7 | 15.3 | 9.8 | 41.5 | 139.4 |
| bi12 | 60.3 | 3.87s | 21.4 | 79.0 | 518.4 |
| bi13 | 39.5 | 41.6 | 12.6 | 207.0 | 46.3 |
| bi14 | 62.5 | 54.2 | 43.0 | 1.48s | 44.7 |
| bi15 | error | error | n/i | error | error |
| bi16 | 71.6 | 9.3 | 9.7 | 202.5 | 58.8 |
| bi17 | 12.8 | 4.03s | 40.2 | error | 103.4 |
| bi18 | 20.7 | 13.8 | 64.8 | 21.6 | 89.8 |
| bi19 | error | error | n/i | error | error |
| bi20 | error | error | n/i | error | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (17) | 1.02× (17) | 4.41× (17) | 0.62× (15) | 0.90× (17) |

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
