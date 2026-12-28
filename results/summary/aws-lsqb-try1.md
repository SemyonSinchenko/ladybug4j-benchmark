# Run `aws-lsqb-try1`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `n/i` = not implemented for that engine.

## lsqb-sf0.1 — lsqb

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| q1 | 638.4 | 203.1 | 27.1 | 401.6 | 48.0 |
| q2 | 205.1 | 127.0 | 26.8 | 105.4 | 19.2 |
| q3 | 309.3 | 547.9 | 14.5 | 4.95s | 3.4 |
| q4 | 550.4 | 69.4 | 91.0 | 17.6 | 6.1 |
| q5 | 643.4 | 105.9 | 83.2 | 23.1 | 45.7 |
| q6 | 1.79s | 36.8 | 17.7 | 139.5 | 10.0 |
| q7 | 854.8 | 141.7 | 37.1 | error | 7.5 |
| q8 | 987.0 | 122.5 | 113.7 | 31.9 | 62.4 |
| q9 | 1.95s | 13.4 | 4.02s | 1.17s | 15.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 7.12× (9) | 10.65× (9) | 4.27× (8) | 44.24× (9) |

## lsqb-sf1 — lsqb

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| q1 | 9.46s | 3.62s | 56.3 | 16.06s | 206.1 |
| q2 | 2.47s | 1.00s | 63.2 | 6.88s | 458.7 |
| q3 | 13.62s | 2.17s | 153.9 | timeout | 361.5 |
| q4 | 7.24s | 76.4 | 122.4 | 410.1 | 79.0 |
| q5 | 7.29s | 1.61s | 222.5 | 645.4 | 806.3 |
| q6 | 51.71s | 167.9 | 252.8 | 4.45s | 1.31s |
| q7 | 9.76s | 1.08s | 138.4 | error | 101.6 |
| q8 | 12.99s | 1.91s | 324.8 | 789.2 | 1.22s |
| q9 | 61.10s | 124.8 | timeout | 57.29s | 1.54s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 17.58× (9) | 71.04× (8) | 3.65× (7) | 28.50× (9) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| lsqb-sf0.1 | lance-csr | lsqb/q7 | error | NotImplementedError: Unsupported Cypher feature: OPTIONAL MATCH from 'message', whose label 'Post\|Comment' is ambiguous |
| lsqb-sf1 | duckpgq | lsqb/q9 | timeout |  |
| lsqb-sf1 | lance-csr | lsqb/q3 | timeout |  |
| lsqb-sf1 | lance-csr | lsqb/q7 | error | NotImplementedError: Unsupported Cypher feature: OPTIONAL MATCH from 'message', whose label 'Post\|Comment' is ambiguous |
