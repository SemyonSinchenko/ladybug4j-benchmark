# Run `cx-dev1`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1, 'budget_s': 5.0}, 'timeout_s': 120.0, 'measure_budget_s': 5.0, 'drop_caches': False}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0', 'relate-bolt': '1.7.0', 'ladybug4j-bolt': '0.1.0 (7ec36e8)'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| b6 | 69.8 | 4.8 | 8.3 | 15.0 | 10.9 | 13.3 | error | 149.9 |
| b7 | 164.5 | 34.3 | 16.5 | 15.0 | 603.2 | 610.1 | error | 377.6 |
| b8 | 375.2 | 38.8 | 23.2 | 17.7 | 958.1 | 983.3 | error | 273.7 |
| b9 | 286.5 | 44.9 | 24.1 | 24.0 | 570.2 | 557.3 | error | 154.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 8.10× (4) | 11.26× (4) | 10.67× (4) | 0.76× (4) | 0.73× (4) | – | 0.85× (4) |

## snb-sf0.1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| m7 | 74.7 | 17.1 | 9.5 | 5.7 | 102.7 | 94.8 | error | 70.4 |
| m8 | 86.2 | 18.5 | 10.3 | 6.6 | 261.2 | 268.2 | error | 265.8 |
| m9 | 138.9 | error | 24.1 | error | 457.6 | 476.4 | error | error |
| m10 | n/i | 50.8 | 14.4 | n/i | n/i | n/i | error | 41.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (3) | 4.51× (2) | 7.25× (3) | 13.14× (2) | 0.42× (3) | 0.42× (3) | – | 0.59× (2) |

## finbench-sf0.1 — custom/timepaths

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| tp1 | 248.3 | 7.9 | 10.3 | ~~10.0~~ ✗ | 236.2 | 218.5 | error | 108.2 |
| tp2 | 424.8 | 18.2 | 9.2 | ~~17.4~~ ✗ | 524.6 | 499.2 | error | 170.3 |
| tp3 | 181.5 | 13.1 | 7.5 | 8.3 | 153.1 | 146.9 | error | 136.3 |
| tp4 | n/i | 12.3 | 13.3 | n/i | n/i | n/i | error | 161.0 |
| tp5 | 103.7 | 22.8 | 7.6 | 12.1 | 147.6 | 143.8 | error | 184.8 |
| tp6 | 164.9 | 28.9 | error | 14.4 | 13.2 | 13.6 | error | 147.7 |
| tp7 | 138.9 | 6.4 | 6.3 | 7.3 | 93.5 | 97.0 | error | 96.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 13.38× (6) | 24.10× (5) | 14.17× (4) | 1.54× (6) | 1.57× (6) | – | 1.38× (6) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | ladybug | custom/math/m9 | error | RuntimeError: Binder exception: Function * did not receive correct arguments: Actual:   (SERIAL,DOUBLE) Expected: (INT128,INT128) -> INT128           (INT64,INT64) -> INT64           (INT32,INT32) ->  |
| snb-sf0.1 | lance-csr | custom/math/m9 | error | ValueError: Cypher syntax error at line 5, column 33: expected 'NOT', '(', 'EXISTS', 'CASE', '[', '{', 'reduce', 'all', 'any', 'none', 'single', '$', '"', ''', 'true', 'false', 'null' or a name, found |
| snb-sf0.1 | ladybug4j | custom/boolean/b6 | error | start:  |
| snb-sf0.1 | ladybug4j | custom/boolean/b7 | error | start:  |
| snb-sf0.1 | ladybug4j | custom/boolean/b8 | error | start:  |
| snb-sf0.1 | ladybug4j | custom/boolean/b9 | error | start:  |
| snb-sf0.1 | ladybug4j | custom/math/m10 | error | start:  |
| snb-sf0.1 | ladybug4j | custom/math/m7 | error | start:  |
| snb-sf0.1 | ladybug4j | custom/math/m8 | error | start:  |
| snb-sf0.1 | ladybug4j | custom/math/m9 | error | start:  |
| snb-sf0.1 | ladybug4j-bolt | custom/math/m9 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SemanticError`: Binder exception: Function * did not receive correct arguments: Actual:   (SERIAL,DOUBLE) Expected: (INT128,INT128) -> INT128          |
| finbench-sf0.1 | duckpgq | custom/timepaths/tp6 | error | BinderException: Binder Error: Vertex pattern (a) has no label and property graph g has 5 vertex tables (Account, Company, Person, Loan, Medium); specify a label |
| finbench-sf0.1 | lance-csr | custom/timepaths/tp1 | ok | mismatch vs neo4j-community: b0: row 0: (220622750000.0, 43764) vs (220645695000.0, 43768) |
| finbench-sf0.1 | lance-csr | custom/timepaths/tp2 | ok | mismatch vs neo4j-community: b0: row 0: (303967542000.0, 60909) vs (304043641000.0, 60924) |
| finbench-sf0.1 | ladybug4j | custom/timepaths/tp1 | error | start:  |
| finbench-sf0.1 | ladybug4j | custom/timepaths/tp2 | error | start:  |
| finbench-sf0.1 | ladybug4j | custom/timepaths/tp3 | error | start:  |
| finbench-sf0.1 | ladybug4j | custom/timepaths/tp4 | error | start:  |
| finbench-sf0.1 | ladybug4j | custom/timepaths/tp5 | error | start:  |
| finbench-sf0.1 | ladybug4j | custom/timepaths/tp6 | error | start:  |
| finbench-sf0.1 | ladybug4j | custom/timepaths/tp7 | error | start:  |
