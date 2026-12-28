# Run `aws-rb-bi`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'relate-bolt': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — snb-bi

| query | relate-bolt |
|---|---:|
| bi1 | 177.9 ? |
| bi2 | 21.6 ? |
| bi3 | 137.7 ? |
| bi4 | 12.63s ? |
| bi5 | 0.9 ? |
| bi6 | 21.4 ? |
| bi7 | 1.2 ? |
| bi8 | 597.7 ? |
| bi9 | 619.7 ? |
| bi10 | 16.1 ? |
| bi11 | 155.3 ? |
| bi12 | 717.2 ? |
| bi13 | 58.5 ? |
| bi14 | 51.4 ? |
| bi15 | error |
| bi16 | 70.8 ? |
| bi17 | 130.7 ? |
| bi18 | 100.6 ? |
| bi19 | error |
| bi20 | error |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — snb-bi

| query | relate-bolt |
|---|---:|
| bi1 | 1.52s ? |
| bi2 | 485.0 ? |
| bi3 | 1.64s ? |
| bi4 | error |
| bi5 | 4.4 ? |
| bi6 | 1.68s ? |
| bi7 | 6.5 ? |
| bi8 | 24.01s ? |
| bi9 | 6.10s ? |
| bi10 | 782.2 ? |
| bi11 | 8.67s ? |
| bi12 | 11.25s ? |
| bi13 | 692.4 ? |
| bi14 | 910.7 ? |
| bi15 | error |
| bi16 | 15.40s ? |
| bi17 | 54.41s ? |
| bi18 | 605.6 ? |
| bi19 | error |
| bi20 | error |
| **speedup vs neo4j-community** (geomean, n) | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | relate-bolt | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: syntax error: ProcedureNotFound: gds.graph.drop |
| snb-sf0.1 | relate-bolt | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf0.1 | relate-bolt | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf1 | relate-bolt | snb-bi/bi15 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: syntax error: ProcedureNotFound: gds.graph.drop |
| snb-sf1 | relate-bolt | snb-bi/bi19 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf1 | relate-bolt | snb-bi/bi20 | error | BoltError: Neo4j error `Neo.ClientError.Procedure.ProcedureNotFound`: syntax error: ProcedureNotFound: gds.shortestPath.dijkstra.stream |
| snb-sf1 | relate-bolt | snb-bi/bi4 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "This statement tried to build a single value of 2 |
