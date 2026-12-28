# Run `aws-all-lsqb`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (7ec36e8)', 'ladybug4j-bolt': '0.1.0 (7ec36e8)', 'lance-csr': '0.20.0', 'neo4j-community': '2026.11.0', 'relate': '1.7.0', 'relate-bolt': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}
- Merged from runs ['aws-rb-lsqb', 'aws-l4j-lsqb', 'aws-lsqb-try1'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## lsqb-sf0.1 — lsqb

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| q1 | 633.7 | 203.1 | 27.1 | 401.6 | 48.0 | 47.3 | 292.6 | 354.8 |
| q2 | 199.0 | 127.0 | 26.8 | 105.4 | 19.2 | 24.5 | 31.1 | 38.4 |
| q3 | 303.8 | 547.9 | 14.5 | 4.95s | 3.4 | 4.0 | 94.3 | 134.4 |
| q4 | 524.3 | 69.4 | 91.0 | 17.6 | 6.1 | 9.2 | 20.7 | 19.3 |
| q5 | 610.8 | 105.9 | 83.2 | 23.1 | 45.7 | 46.4 | 40.4 | 36.5 |
| q6 | 1.80s | 36.8 | 17.7 | 139.5 | 10.0 | 10.4 | 11.8 | 12.3 |
| q7 | 817.2 | 141.7 | 37.1 | error | 7.5 | 10.8 | 84.0 | 86.4 |
| q8 | 944.1 | 122.5 | 113.7 | 31.9 | 62.4 | 62.1 | 88.2 | 82.0 |
| q9 | 1.93s | 13.4 | 4.02s | 1.17s | 15.6 | 16.0 | 18.4 | 15.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 6.93× (9) | 10.36× (9) | 4.17× (8) | 43.03× (9) | 37.55× (9) | 14.51× (9) | 13.92× (9) |

## lsqb-sf1 — lsqb

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| q1 | 9.44s | 3.62s | 56.3 | 16.06s | 206.1 | 225.9 | 8.20s | 8.15s |
| q2 | 2.42s | 1.00s | 63.2 | 6.88s | 458.7 | 507.3 | 159.5 | 179.8 |
| q3 | 13.38s | 2.17s | 153.9 | timeout | 361.5 | 372.1 | 366.6 | 375.8 |
| q4 | 8.20s | 76.4 | 122.4 | 410.1 | 79.0 | 89.6 | 61.5 | 59.9 |
| q5 | 7.32s | 1.61s | 222.5 | 645.4 | 806.3 | 823.7 | 343.3 | 337.9 |
| q6 | 64.46s | 167.9 | 252.8 | 4.45s | 1.31s | 1.29s | 90.9 | 90.3 |
| q7 | 9.67s | 1.08s | 138.4 | error | 101.6 | 113.7 | 997.3 | 1.03s |
| q8 | 13.16s | 1.91s | 324.8 | 789.2 | 1.22s | 1.25s | 1.04s | 1.02s |
| q9 | 61.22s | 124.8 | timeout | 57.29s | 1.54s | 1.54s | 31.0 | 32.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 18.21× (9) | 73.88× (8) | 3.83× (7) | 29.51× (9) | 27.94× (9) | 40.79× (9) | 40.16× (9) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| lsqb-sf0.1 | lance-csr | lsqb/q7 | error | NotImplementedError: Unsupported Cypher feature: OPTIONAL MATCH from 'message', whose label 'Post\|Comment' is ambiguous |
| lsqb-sf1 | duckpgq | lsqb/q9 | timeout |  |
| lsqb-sf1 | lance-csr | lsqb/q3 | timeout |  |
| lsqb-sf1 | lance-csr | lsqb/q7 | error | NotImplementedError: Unsupported Cypher feature: OPTIONAL MATCH from 'message', whose label 'Post\|Comment' is ambiguous |
