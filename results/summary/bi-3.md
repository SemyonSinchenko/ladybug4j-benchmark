# Run `bi-3`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1}, 'timeout_s': 120.0, 'measure_budget_s': 300.0, 'drop_caches': False}
- Engine versions: {'neo4j-community': '2026.11.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `n/i` = not implemented for that engine.

## snb-sf0.1 — snb-bi

| query | neo4j-community |
|---|---:|
| bi1 | 313.3 |
| bi2 | 42.2 |
| bi3 | 111.8 |
| bi4 | 4.77s |
| bi5 | 10.1 |
| bi6 | 24.4 |
| bi7 | 13.8 |
| bi8 | 157.6 |
| bi9 | 218.6 |
| bi10 | timeout |
| bi11 | 113.8 |
| bi12 | 210.6 |
| bi13 | 101.2 |
| bi14 | 234.2 |
| bi15 | error |
| bi16 | 154.4 |
| bi17 | 27.3 |
| bi18 | 59.6 |
| bi19 | error |
| bi20 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (16) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | neo4j-community | snb-bi/bi10 | timeout |  |
| snb-sf0.1 | neo4j-community | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.graph.drop` registered for this database instance. Please ensure you've spelled the proce |
| snb-sf0.1 | neo4j-community | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
| snb-sf0.1 | neo4j-community | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: There is no procedure with the name `gds.shortestPath.dijkstra.stream` registered for this database instance. Please ensure you've |
