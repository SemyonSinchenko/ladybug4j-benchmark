# Run `aws-all2-lsqb`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (2dc6e05, codegen interpreted)', 'ladybug4j-bolt': '0.1.0 (2dc6e05)', 'ladybug4j-eager': '0.1.0 (2dc6e05, codegen eager)', 'lance-csr': '0.20.0', 'neo4j-community': '2026.11.0', 'relate': '1.7.0', 'relate-bolt': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}
- Merged from runs ['aws-l4j2-lsqb', 'aws-rb-lsqb', 'aws-l4j-lsqb', 'aws-lsqb-try1'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## lsqb-sf0.1 — lsqb

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| q1 | 633.7 | 203.1 | 27.1 | 401.6 | 48.0 | 47.3 | 269.0 | 263.0 | 258.3 |
| q2 | 199.0 | 127.0 | 26.8 | 105.4 | 19.2 | 24.5 | 20.0 | 23.5 | 21.4 |
| q3 | 303.8 | 547.9 | 14.5 | 4.95s | 3.4 | 4.0 | 35.8 | 36.4 | 35.5 |
| q4 | 524.3 | 69.4 | 91.0 | 17.6 | 6.1 | 9.2 | 8.2 | 6.6 | 7.8 |
| q5 | 610.8 | 105.9 | 83.2 | 23.1 | 45.7 | 46.4 | 29.6 | 31.6 | 31.1 |
| q6 | 1.80s | 36.8 | 17.7 | 139.5 | 10.0 | 10.4 | 7.4 | 6.2 | 6.0 |
| q7 | 817.2 | 141.7 | 37.1 | error | 7.5 | 10.8 | 73.6 | 78.4 | 88.6 |
| q8 | 944.1 | 122.5 | 113.7 | 31.9 | 62.4 | 62.1 | 74.6 | 80.0 | 80.9 |
| q9 | 1.93s | 13.4 | 4.02s | 1.17s | 15.6 | 16.0 | 12.8 | 13.1 | 12.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 6.93× (9) | 10.36× (9) | 4.17× (8) | 43.03× (9) | 37.55× (9) | 22.28× (9) | 22.34× (9) | 22.04× (9) |

## lsqb-sf1 — lsqb

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| q1 | 9.44s | 3.62s | 56.3 | 16.06s | 206.1 | 225.9 | 7.89s | 8.18s | 7.92s |
| q2 | 2.42s | 1.00s | 63.2 | 6.88s | 458.7 | 507.3 | 152.2 | 151.8 | 157.5 |
| q3 | 13.38s | 2.17s | 153.9 | timeout | 361.5 | 372.1 | 315.2 | 318.9 | 321.6 |
| q4 | 8.20s | 76.4 | 122.4 | 410.1 | 79.0 | 89.6 | 48.6 | 47.7 | 48.3 |
| q5 | 7.32s | 1.61s | 222.5 | 645.4 | 806.3 | 823.7 | 338.3 | 350.3 | 350.6 |
| q6 | 64.46s | 167.9 | 252.8 | 4.45s | 1.31s | 1.29s | 90.2 | 55.5 | 54.5 |
| q7 | 9.67s | 1.08s | 138.4 | error | 101.6 | 113.7 | 1.03s | 1.07s | 1.07s |
| q8 | 13.16s | 1.91s | 324.8 | 789.2 | 1.22s | 1.25s | 1.03s | 1.07s | 1.05s |
| q9 | 61.22s | 124.8 | timeout | 57.29s | 1.54s | 1.54s | 27.0 | 27.2 | 27.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 18.21× (9) | 73.88×* (8) | 3.83×* (7) | 29.51× (9) | 27.94× (9) | 43.65× (9) | 45.31× (9) | 45.40× (9) |

\* Counting timeouts as the time limit: duckpgq 38.39× (9); lance-csr 2.20× (8).

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| lsqb-sf0.1 | lance-csr | lsqb/q7 | error | NotImplementedError: Unsupported Cypher feature: OPTIONAL MATCH from 'message', whose label 'Post\|Comment' is ambiguous |
| lsqb-sf1 | duckpgq | lsqb/q9 | timeout |  |
| lsqb-sf1 | lance-csr | lsqb/q3 | timeout |  |
| lsqb-sf1 | lance-csr | lsqb/q7 | error | NotImplementedError: Unsupported Cypher feature: OPTIONAL MATCH from 'message', whose label 'Post\|Comment' is ambiguous |
