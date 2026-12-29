# Run `aws-all4-lsqb`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (86912b8, codegen interpreted)', 'ladybug4j-bolt': '0.1.0 (86912b8)', 'ladybug4j-eager': '0.1.0 (86912b8, codegen eager)', 'lance-csr': '0.20.0', 'neo4j-community': '2026.11.0', 'relate': '1.7.0', 'relate-bolt': '1.7.0'}
- Git: {'sha': '3e038b2500adda1a499e0c48b19bf91ba1deb17e', 'dirty': True}
- Merged from runs ['aws-l4j3-lsqb', 'aws-all2-lsqb'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## lsqb-sf0.1 — lsqb

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| q1 | 633.7 | 203.1 | 27.1 | 401.6 | 48.0 | 47.3 | 258.0 | 265.7 | 241.4 |
| q2 | 199.0 | 127.0 | 26.8 | 105.4 | 19.2 | 24.5 | 23.1 | 21.0 | 24.0 |
| q3 | 303.8 | 547.9 | 14.5 | 4.95s | 3.4 | 4.0 | 35.9 | 36.8 | 35.9 |
| q4 | 524.3 | 69.4 | 91.0 | 17.6 | 6.1 | 9.2 | 7.5 | 6.9 | 7.6 |
| q5 | 610.8 | 105.9 | 83.2 | 23.1 | 45.7 | 46.4 | 31.4 | 28.4 | 34.8 |
| q6 | 1.80s | 36.8 | 17.7 | 139.5 | 10.0 | 10.4 | 6.9 | 6.0 | 6.6 |
| q7 | 817.2 | 141.7 | 37.1 | error | 7.5 | 10.8 | 79.5 | 85.3 | 84.7 |
| q8 | 944.1 | 122.5 | 113.7 | 31.9 | 62.4 | 62.1 | 75.4 | 77.4 | 79.4 |
| q9 | 1.93s | 13.4 | 4.02s | 1.17s | 15.6 | 16.0 | 13.0 | 13.0 | 13.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 6.93× (9) | 10.36× (9) | 4.17× (8) | 43.03× (9) | 37.55× (9) | 22.00× (9) | 22.71× (9) | 21.58× (9) |

## lsqb-sf1 — lsqb

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| q1 | 9.44s | 3.62s | 56.3 | 16.06s | 206.1 | 225.9 | 8.09s | 7.97s | 8.23s |
| q2 | 2.42s | 1.00s | 63.2 | 6.88s | 458.7 | 507.3 | 150.1 | 152.2 | 153.2 |
| q3 | 13.38s | 2.17s | 153.9 | timeout | 361.5 | 372.1 | 312.1 | 320.3 | 315.8 |
| q4 | 8.20s | 76.4 | 122.4 | 410.1 | 79.0 | 89.6 | 47.9 | 46.1 | 51.7 |
| q5 | 7.32s | 1.61s | 222.5 | 645.4 | 806.3 | 823.7 | 335.3 | 348.0 | 345.9 |
| q6 | 64.46s | 167.9 | 252.8 | 4.45s | 1.31s | 1.29s | 88.6 | 57.9 | 56.6 |
| q7 | 9.67s | 1.08s | 138.4 | error | 101.6 | 113.7 | 992.3 | 1.05s | 1.07s |
| q8 | 13.16s | 1.91s | 324.8 | 789.2 | 1.22s | 1.25s | 991.6 | 1.03s | 1.02s |
| q9 | 61.22s | 124.8 | timeout | 57.29s | 1.54s | 1.54s | 26.4 | 26.7 | 26.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 18.21× (9) | 73.88×* (8) | 3.83×* (7) | 29.51× (9) | 27.94× (9) | 44.29× (9) | 45.82× (9) | 45.16× (9) |

\* Counting timeouts as the time limit: duckpgq 38.39× (9); lance-csr 2.20× (8).

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| lsqb-sf0.1 | lance-csr | lsqb/q7 | error | NotImplementedError: Unsupported Cypher feature: OPTIONAL MATCH from 'message', whose label 'Post\|Comment' is ambiguous |
| lsqb-sf1 | duckpgq | lsqb/q9 | timeout |  |
| lsqb-sf1 | lance-csr | lsqb/q3 | timeout |  |
| lsqb-sf1 | lance-csr | lsqb/q7 | error | NotImplementedError: Unsupported Cypher feature: OPTIONAL MATCH from 'message', whose label 'Post\|Comment' is ambiguous |
