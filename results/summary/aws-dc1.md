# Run `aws-dc1`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.21.0', 'ladybug4j': '0.1.0 (86912b8, codegen interpreted)', 'ladybug4j-eager': '0.1.0 (86912b8, codegen eager)', 'ladybug4j-bolt': '0.1.0 (86912b8)'}
- Git: {'sha': '8b6de2d3b426dbe8591ee94232cbd4ec27ae628b', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## temporal-sf1 — custom/decimal

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| dc1 | n/i | 39.4 | 1.1 | 21.6 | n/i | n/i | 7.9 | 5.3 | 6.8 |
| dc2 | n/i | 32.1 | 10.7 | 55.1 | n/i | n/i | 8.8 | 7.7 | 7.2 |
| dc3 | n/i | 59.8 | 2.5 | 15.4 | n/i | n/i | 18.4 | 14.6 | 15.7 |
| dc4 | n/i | 55.6 | 22.4 | 52.9 | n/i | n/i | 13.1 | 7.9 | 6.9 |
| dc5 | n/i | 67.8 | 19.3 | n/i | n/i | n/i | error | error | error |
| dc6 | n/i | 46.7 | 5.0 | 19.9 | n/i | n/i | 30.6 | 31.4 | 31.2 |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – | – | – |

## temporal-sf10 — custom/decimal

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| dc1 | n/i | 289.3 | 2.9 | 180.6 | n/i | n/i | 30.2 | 23.4 | 24.4 |
| dc2 | n/i | 238.0 | 56.7 | 488.0 | n/i | n/i | 43.8 | 35.3 | 32.8 |
| dc3 | n/i | 477.1 | 7.3 | 119.3 | n/i | n/i | 105.9 | 89.4 | 92.4 |
| dc4 | n/i | 440.6 | 124.2 | 360.6 | n/i | n/i | 96.4 | 38.2 | 39.2 |
| dc5 | n/i | 533.7 | 107.3 | n/i | n/i | n/i | error | error | error |
| dc6 | n/i | 353.0 | 19.6 | 209.0 | n/i | n/i | 227.2 | 228.0 | 240.8 |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| temporal-sf1 | ladybug4j | custom/decimal/dc5 | error | UnsupportedFeatureError: LBJ-binder-unsupported-types: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): FLOOR over [DECIMAL] |
| temporal-sf1 | ladybug4j-eager | custom/decimal/dc5 | error | UnsupportedFeatureError: LBJ-binder-unsupported-types: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): FLOOR over [DECIMAL] |
| temporal-sf1 | ladybug4j-bolt | custom/decimal/dc5 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): FLOOR over [DECIMAL] |
| temporal-sf10 | ladybug4j | custom/decimal/dc5 | error | UnsupportedFeatureError: LBJ-binder-unsupported-types: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): FLOOR over [DECIMAL] |
| temporal-sf10 | ladybug4j-eager | custom/decimal/dc5 | error | UnsupportedFeatureError: LBJ-binder-unsupported-types: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): FLOOR over [DECIMAL] |
| temporal-sf10 | ladybug4j-bolt | custom/decimal/dc5 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): FLOOR over [DECIMAL] |
