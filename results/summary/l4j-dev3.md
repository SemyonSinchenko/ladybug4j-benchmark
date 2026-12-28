# Run `l4j-dev3`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1, 'budget_s': 5.0}, 'timeout_s': 120.0, 'measure_budget_s': 5.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug4j': '0.1.0 (7ec36e8)', 'ladybug4j-bolt': '0.1.0 (7ec36e8)'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — spill/agg

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| a1 | 4.27s | 4.91s | error |
| a2 | 4.69s | 5.79s | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 0.84× (2) | – |

## snb-sf0.1 — spill/join

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| j1 | 15.16s | 998.0 | error |
| j2 | 4.68s | 586.1 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 11.01× (2) | – |

## snb-sf0.1 — spill/planner

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| pl1 | 5.33s | 518.7 | error |
| pl2 | 622.6 | 165.1 | error |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 6.22× (2) | – |

## snb-sf0.1 — spill/sort

| query | neo4j-community | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|
| so1 | 9.94s | 2.54s | 2.56s |
| so2 | 4.28s | 6.13s | 5.82s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 1.65× (2) | 1.69× (2) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | ladybug4j-bolt | spill/agg/a1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'coLikes' has type INT128, which has values outsid |
| snb-sf0.1 | ladybug4j-bolt | spill/agg/a2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'paths' has type INT128, which has values outside  |
| snb-sf0.1 | ladybug4j-bolt | spill/join/j1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'weighted' has type INT128, which has values outsi |
| snb-sf0.1 | ladybug4j-bolt | spill/join/j2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'tags' has type INT128, which has values outside a |
| snb-sf0.1 | ladybug4j-bolt | spill/planner/pl1 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'messages' has type INT128, which has values outsi |
| snb-sf0.1 | ladybug4j-bolt | spill/planner/pl2 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: bolt.BoltColumnType (LBJ-bolt-column-type): column 'isolated' has type INT128, which has values outsi |
