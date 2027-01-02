# Run `aws-all9-lsqb`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (92c580d, codegen adaptive)', 'ladybug4j-bolt': '0.1.0 (92c580d)', 'lance-csr': '0.21.0', 'neo4j-community': '2026.11.0', 'neug': '0.4.1', 'relate': '1.7.0', 'relate-bolt': '1.7.0'}
- Git: {'sha': '5d57f6eed42e1e8592c70f7461acc979a9eedecc', 'dirty': True}
- Merged from runs ['aws-l4j4-lsqb', 'aws-all8-lsqb'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## lsqb-sf0.1 — lsqb

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| q1 | 633.7 | 203.1 | 27.1 | 146.8 | 48.0 | 47.3 | 256.2 | 259.4 | 244.9 |
| q2 | 199.0 | 127.0 | 26.8 | 8.2 | 19.2 | 24.5 | 24.7 | 23.6 | 46.6 |
| q3 | 303.8 | 547.9 | 14.5 | 370.6 | 3.4 | 4.0 | 37.6 | 35.8 | 64.2 |
| q4 | 524.3 | 69.4 | 91.0 | 5.3 | 6.1 | 9.2 | 8.3 | 7.7 | 25.1 |
| q5 | 610.8 | 105.9 | 83.2 | 21.3 | 45.7 | 46.4 | 32.1 | 33.1 | 123.2 |
| q6 | 1.80s | 36.8 | 17.7 | 136.0 | 10.0 | 10.4 | 7.2 | 7.5 | 244.2 |
| q7 | 817.2 | 141.7 | 37.1 | 19.6 | 7.5 | 10.8 | 86.2 | 80.3 | 64.7 |
| q8 | 944.1 | 122.5 | 113.7 | 30.9 | 62.4 | 62.1 | 79.9 | 82.4 | 90.9 |
| q9 | 1.93s | 13.4 | 4.02s | 1.15s | 15.6 | 16.0 | 12.8 | 13.2 | 259.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 6.93× (9) | 10.36× (9) | 12.40× (9) | 43.03× (9) | 37.55× (9) | 21.07× (9) | 21.28× (9) | 6.97× (9) |

## lsqb-sf1 — lsqb

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| q1 | 9.44s | 3.62s | 56.3 | 4.03s | 206.1 | 225.9 | 8.19s | 8.21s | 6.74s |
| q2 | 2.42s | 1.00s | 63.2 | 89.3 | 458.7 | 507.3 | 154.7 | 163.6 | 1.20s |
| q3 | 13.38s | 2.17s | 153.9 | 16.39s | 361.5 | 372.1 | 330.3 | 326.4 | 1.40s |
| q4 | 8.20s | 76.4 | 122.4 | 101.4 | 79.0 | 89.6 | 50.8 | 48.2 | 247.2 |
| q5 | 7.32s | 1.61s | 222.5 | 631.1 | 806.3 | 823.7 | 354.9 | 357.0 | 1.62s |
| q6 | 64.46s | 167.9 | 252.8 | 4.45s | 1.31s | 1.29s | 59.5 | 56.2 | 7.69s |
| q7 | 9.67s | 1.08s | 138.4 | 473.9 | 101.6 | 113.7 | 969.0 | 992.9 | 948.4 |
| q8 | 13.16s | 1.91s | 324.8 | 759.1 | 1.22s | 1.25s | 1.04s | 1.06s | 1.38s |
| q9 | 61.22s | 124.8 | timeout | 58.19s | 1.54s | 1.54s | 27.2 | 26.5 | 9.44s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (9) | 18.21× (9) | 73.88×* (8) | 8.62× (9) | 29.51× (9) | 27.94× (9) | 44.94× (9) | 45.16× (9) | 6.53× (9) |

\* Counting timeouts as the time limit: duckpgq 38.39× (9).

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| lsqb-sf1 | duckpgq | lsqb/q9 | timeout |  |
