# Run `dev-lsqb-01`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev`, limits `{'name': 'none'}`
- Suite: {'rounds': 2, 'warmup': {'max_rounds': 2}, 'timeout_s': 120.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `n/i` = not implemented for that engine.

## lsqb-sf0.1 — lsqb

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| q1 | 477.9 | 1.06s | 91.1 | 1.56s | 85.6 |
| q2 | 157.8 | 241.9 | 83.7 | 540.2 | 74.1 |
| q3 | 286.1 | 1.16s | 48.6 | 9.01s | 18.9 |
| q4 | 502.9 | 125.3 | 217.3 | 69.7 | 23.7 |
| q5 | 548.6 | 202.0 | 309.8 | 107.5 | 135.6 |
| q6 | 1.77s | 84.7 | 45.2 | 314.5 | 54.3 |
| q7 | 663.7 | 590.3 | 148.6 | error | 33.5 |
| q8 | 1.68s | 232.9 | 368.9 | 152.4 | 215.8 |
| q9 | 5.93s | 25.3 | 20.22s | 3.02s | 91.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 3.16× (9) | 3.37× (9) | 1.37× (8) | 11.97× (9) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| lsqb-sf0.1 | lance-csr | lsqb/q7 | error | NotImplementedError: Unsupported Cypher feature: OPTIONAL MATCH from 'message', whose label 'Post\|Comment' is ambiguous |
