# Run `aws-all10-temporal`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (53a9826, codegen adaptive)', 'ladybug4j-bolt': '0.1.0 (53a9826)', 'lance-csr': '0.21.0', 'neo4j-community': None, 'neug': None, 'relate': None, 'relate-bolt': None}
- Git: {'sha': '5d57f6eed42e1e8592c70f7461acc979a9eedecc', 'dirty': True}
- Merged from runs ['aws-l4j5-temporal', 'aws-all9-temporal'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `≠` = documented semantic difference (the query's toml says why; also not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## temporal-sf1 — custom/decimal

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| dc1 | n/i | 39.4 | 1.1 | 21.6 | n/i | n/i | 7.9 | 6.8 | n/i |
| dc2 | n/i | 32.1 | 10.7 | 55.1 | n/i | n/i | 8.8 | 7.2 | n/i |
| dc3 | n/i | 59.8 | 2.5 | 15.4 | n/i | n/i | 18.4 | 15.7 | n/i |
| dc4 | n/i | 55.6 | 22.4 | 52.9 | n/i | n/i | 13.1 | 6.9 | n/i |
| dc5 | n/i | 67.8 | 19.3 | n/i | n/i | n/i | error | error | n/i |
| dc6 | n/i | 46.7 | 5.0 | 19.9 | n/i | n/i | 30.6 | 31.2 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – | – | – |

## temporal-sf1 — custom/temporal

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| a01 | n/i | 7.1 | 3.3 | 20.4 | n/i | n/i | 8.9 | 11.6 | n/i |
| a02 | n/i | 5.8 | 2.0 | 11.5 | n/i | n/i | 7.0 | 9.6 | n/i |
| a03 | n/i | 24.2 | 2.5 | 25.1 | n/i | n/i | 16.1 | 16.3 | n/i |
| a04 | n/i | 108.0 | 2.8 | 25.6 | n/i | n/i | 11.8 | 10.4 | n/i |
| a05 | n/i | 267.6 | 8.9 | 11.7 | n/i | n/i | 5.7 | 5.9 | n/i |
| a06 | n/i | 26.0 | 3.6 | 21.7 | n/i | n/i | 13.0 | 11.7 | n/i |
| a07 | n/i | 7.5 | 3.1 | 17.9 | n/i | n/i | 4.1 | 5.8 | n/i |
| a08 | n/i | 20.5 | 3.7 | 41.5 | n/i | n/i | 11.5 | 18.6 | n/i |
| a09 | n/i | 32.2 | 6.4 | 39.9 | n/i | n/i | 15.7 | 45.9 | n/i |
| a10 | n/i | 25.7 | 4.9 | 44.6 | n/i | n/i | 18.2 | 29.9 | n/i |
| a11 | n/i | 3.5 | 1.2 | 13.1 | n/i | n/i | 2.2 | 2.3 | n/i |
| a12 | n/i | 3.0 | 1.2 | 14.4 | n/i | n/i | 1.7 | 1.8 | n/i |
| a13 | n/i | 3.1 | 1.1 | 10.7 | n/i | n/i | 1.8 | 1.5 | n/i |
| a14 | n/i | 4.2 | 2.9 | 27.4 | n/i | n/i | 4.6 | 4.3 | n/i |
| a15 | n/i | 5.9 | 3.3 | 16.8 | n/i | n/i | 2.8 | 2.8 | n/i |
| b01 | n/i | 565.8 | 64.1 | 64.0 | n/i | n/i | 14.9 | 12.8 | n/i |
| b02 | n/i | 1.76s | 66.2 | 54.1 | n/i | n/i | 299.2 | 299.4 | n/i |
| c01 | n/i | 5.23s | 12.9 | 460.0 | n/i | n/i | 149.5 | 150.2 | n/i |
| c02 | n/i | 5.10s | 12.9 | 433.1 | n/i | n/i | 147.9 | 147.2 | n/i |
| c03 | n/i | 79.8 | 3.9 | 292.1 | n/i | n/i | 6.1 | 5.9 | n/i |
| c04 | n/i | 8.00s | 22.8 | 767.0 | n/i | n/i | 149.2 | 149.4 | n/i |
| c05 | n/i | 7.60s | 22.0 | 774.0 | n/i | n/i | 149.6 | 150.2 | n/i |
| c06 | n/i | 109.5 | 5.8 | 366.4 | n/i | n/i | 4.5 | 5.5 | n/i |
| c07 | n/i | 12.73s | 30.1 | 1.10s | n/i | n/i | 150.5 | 150.8 | n/i |
| c08 | n/i | 12.79s | 29.8 | 1.10s | n/i | n/i | 150.6 | 149.8 | n/i |
| c09 | n/i | 175.9 | 8.1 | 404.9 | n/i | n/i | 4.7 | 5.6 | n/i |
| a01_ctl | n/i | 41.4 | 7.9 | 45.9 | n/i | n/i | 25.4 | 62.7 | n/i |
| a02_ctl | n/i | 5.1 | 2.2 | 4.1 | n/i | n/i | 7.8 | 8.6 | n/i |
| a03_ctl | n/i | 41.4 | 2.3 | 15.3 | n/i | n/i | 15.0 | 14.3 | n/i |
| a04_ctl | n/i | 15.0 | 2.6 | 23.3 | n/i | n/i | 7.4 | 9.2 | n/i |
| a05_ctl | n/i | 4.3 | 2.1 | 4.6 | n/i | n/i | 7.2 | 7.4 | n/i |
| a06_ctl | n/i | 21.1 | 4.4 | 22.8 | n/i | n/i | 18.9 | 19.7 | n/i |
| a07_ctl | n/i | 50.1 | 8.1 | 44.6 | n/i | n/i | 21.5 | 66.1 | n/i |
| a08_ctl | n/i | 27.0 | 5.4 | 74.4 | n/i | n/i | 24.9 | 45.3 | n/i |
| a09_ctl | n/i | 16.0 | 4.8 | 22.0 | n/i | n/i | 13.6 | 44.0 | n/i |
| a10_ctl | n/i | 18.8 | 4.7 | 22.2 | n/i | n/i | 14.7 | 54.7 | n/i |
| a11_ctl | n/i | 36.4 | 1.1 | 15.1 | n/i | n/i | 4.2 | 3.6 | n/i |
| a12_ctl | n/i | 36.5 | 1.1 | 13.2 | n/i | n/i | 3.7 | 3.5 | n/i |
| a13_ctl | n/i | 36.4 | 1.1 | 14.2 | n/i | n/i | 3.9 | 3.9 | n/i |
| a14_ctl | n/i | 293.8 | 52.0 | 64.6 | n/i | n/i | 29.0 | 26.3 | n/i |
| a15_ctl | n/i | 37.7 | 2.8 | 14.2 | n/i | n/i | 11.2 | 10.6 | n/i |
| b01_ctl | n/i | 28.2 | 47.2 | 56.2 | n/i | n/i | 20.4 | 22.7 | n/i |
| b02_ctl | n/i | 451.2 | 140.8 | 215.5 | n/i | n/i | 450.1 | 442.2 | n/i |
| c01_ctl | n/i | 3.12s | 8.6 | 510.7 | n/i | n/i | 10.1 | 10.0 | n/i |
| c02_ctl | n/i | 3.12s | 8.2 | 487.8 | n/i | n/i | 5.2 | 5.2 | n/i |
| c03_ctl | n/i | 43.7 | 3.6 | 130.8 | n/i | n/i | 10.8 | 12.4 | n/i |
| c04_ctl | n/i | 4.32s | 13.7 | 1.44s | n/i | n/i | 148.2 | 173.5 | n/i |
| c05_ctl | n/i | 4.32s | 11.4 | 88.5 | n/i | n/i | 121.4 | 160.1 | n/i |
| c06_ctl | n/i | 58.2 | 6.8 | 39.2 | n/i | n/i | 20.2 | 33.1 | n/i |
| c07_ctl | n/i | 5.83s | 30.6 | 3.09s | n/i | n/i | 537.9 | 576.8 | n/i |
| c08_ctl | n/i | 5.81s | 26.3 | 1.11s | n/i | n/i | 499.4 | 565.9 | n/i |
| c09_ctl | n/i | 85.1 | 10.8 | 55.5 | n/i | n/i | 37.2 | 64.6 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – | – | – |

## temporal-sf10 — custom/decimal

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| dc1 | n/i | 289.3 | 2.9 | 180.6 | n/i | n/i | 30.2 | 24.4 | n/i |
| dc2 | n/i | 238.0 | 56.7 | 488.0 | n/i | n/i | 43.8 | 32.8 | n/i |
| dc3 | n/i | 477.1 | 7.3 | 119.3 | n/i | n/i | 105.9 | 92.4 | n/i |
| dc4 | n/i | 440.6 | 124.2 | 360.6 | n/i | n/i | 96.4 | 39.2 | n/i |
| dc5 | n/i | 533.7 | 107.3 | n/i | n/i | n/i | error | error | n/i |
| dc6 | n/i | 353.0 | 19.6 | 209.0 | n/i | n/i | 227.2 | 240.8 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – | – | – |

## temporal-sf10 — custom/temporal

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt | neug |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| a01 | n/i | 30.7 | 9.6 | 239.4 | n/i | n/i | 22.6 | 34.3 | n/i |
| a02 | n/i | 30.1 | 4.7 | 68.2 | n/i | n/i | 20.8 | 21.9 | n/i |
| a03 | n/i | 187.9 | 6.9 | 197.8 | n/i | n/i | 75.2 | 74.9 | n/i |
| a04 | n/i | 117.1 | 8.4 | 198.8 | n/i | n/i | 39.8 | 47.0 | n/i |
| a05 | n/i | 2.23s | 38.7 | 115.2 | n/i | n/i | 28.2 | 29.1 | n/i |
| a06 | n/i | 212.1 | 9.9 | 162.4 | n/i | n/i | 64.5 | 68.9 | n/i |
| a07 | n/i | 31.1 | 7.9 | 241.1 | n/i | n/i | 14.8 | 27.6 | n/i |
| a08 | n/i | 145.0 | 13.6 | 382.0 | n/i | n/i | 62.4 | 124.8 | n/i |
| a09 | n/i | 253.1 | 17.9 | 326.7 | n/i | n/i | 143.7 | 409.7 | n/i |
| a10 | n/i | 184.5 | 18.3 | 383.4 | n/i | n/i | 75.9 | 170.0 | n/i |
| a11 | n/i | 14.5 | 2.2 | 224.8 | n/i | n/i | 9.4 | 9.2 | n/i |
| a12 | n/i | 11.4 | 2.2 | 104.1 | n/i | n/i | 6.4 | 7.4 | n/i |
| a13 | n/i | 10.4 | 2.0 | 78.1 | n/i | n/i | 5.5 | 6.0 | n/i |
| a14 | n/i | 13.6 | 7.4 | 247.7 | n/i | n/i | 8.0 | 9.2 | n/i |
| a15 | n/i | 30.1 | 7.7 | 266.8 | n/i | n/i | 11.5 | 12.2 | n/i |
| b01 | n/i | 5.15s | 291.6 | 764.8 | n/i | n/i | 102.1 | 101.8 | n/i |
| b02 | n/i | 16.20s | 357.2 | 907.6 | n/i | n/i | 2.84s | 3.00s | n/i |
| c01 | n/i | 56.65s | 102.1 | 9.19s | n/i | n/i | 2.41s | 2.37s | n/i |
| c02 | n/i | 56.43s | 84.4 | 9.25s | n/i | n/i | 2.37s | 2.32s | n/i |
| c03 | n/i | 129.0 | 10.6 | 1.15s | n/i | n/i | 18.2 | 21.1 | n/i |
| c04 | n/i | 94.33s | 128.5 | 17.62s | n/i | n/i | 2.39s | 2.37s | n/i |
| c05 | n/i | 94.59s | 126.9 | 17.59s | n/i | n/i | 2.49s | 2.40s | n/i |
| c06 | n/i | 196.7 | 14.7 | 1.64s | n/i | n/i | 16.9 | 16.8 | n/i |
| c07 | n/i | 159.53s | 243.6 | 24.49s | n/i | n/i | 2.44s | 2.33s | n/i |
| c08 | n/i | 165.61s | 241.6 | 24.55s | n/i | n/i | 2.47s | 2.41s | n/i |
| c09 | n/i | 285.9 | 18.8 | 1.64s | n/i | n/i | 16.7 | 17.0 | n/i |
| a01_ctl | n/i | 333.7 | 21.5 | 215.6 | n/i | n/i | 182.8 | 497.9 | n/i |
| a02_ctl | n/i | 27.5 | 6.9 | 33.0 | n/i | n/i | 43.9 | 44.1 | n/i |
| a03_ctl | n/i | 322.8 | 6.8 | 123.0 | n/i | n/i | 96.3 | 96.5 | n/i |
| a04_ctl | n/i | 109.4 | 8.3 | 183.1 | n/i | n/i | 36.5 | 43.8 | n/i |
| a05_ctl | n/i | 26.7 | 6.9 | 36.9 | n/i | n/i | 46.6 | 44.0 | n/i |
| a06_ctl | n/i | 148.9 | 16.1 | 167.6 | n/i | n/i | 136.2 | 140.3 | n/i |
| a07_ctl | n/i | 403.0 | 22.1 | 268.3 | n/i | n/i | 178.0 | 499.2 | n/i |
| a08_ctl | n/i | 198.8 | 17.3 | 678.7 | n/i | n/i | 155.1 | 326.0 | n/i |
| a09_ctl | n/i | 117.6 | 13.0 | 148.0 | n/i | n/i | 127.9 | 383.3 | n/i |
| a10_ctl | n/i | 143.1 | 12.7 | 151.6 | n/i | n/i | 131.5 | 409.8 | n/i |
| a11_ctl | n/i | 287.6 | 2.8 | 177.1 | n/i | n/i | 24.2 | 26.6 | n/i |
| a12_ctl | n/i | 288.0 | 2.8 | 178.3 | n/i | n/i | 23.1 | 25.0 | n/i |
| a13_ctl | n/i | 288.1 | 2.8 | 176.9 | n/i | n/i | 24.0 | 25.1 | n/i |
| a14_ctl | n/i | 2.66s | 215.1 | 712.3 | n/i | n/i | 225.3 | 219.5 | n/i |
| a15_ctl | n/i | 299.8 | 9.3 | 189.8 | n/i | n/i | 64.9 | 64.8 | n/i |
| b01_ctl | n/i | 212.9 | 194.2 | 665.5 | n/i | n/i | 180.8 | 168.6 | n/i |
| b02_ctl | n/i | 4.66s | 1.16s | 2.85s | n/i | n/i | 4.45s | 4.58s | n/i |
| c01_ctl | n/i | 35.13s | 28.0 | 12.02s | n/i | n/i | 63.1 | 59.9 | n/i |
| c02_ctl | n/i | 34.88s | 26.6 | 12.00s | n/i | n/i | 32.8 | 32.5 | n/i |
| c03_ctl | n/i | 90.8 | 8.6 | 658.9 | n/i | n/i | 15.7 | 23.1 | n/i |
| c04_ctl | n/i | 52.47s | 65.0 | 41.00s | n/i | n/i | 2.76s | 2.77s | n/i |
| c05_ctl | n/i | 52.72s | 57.7 | 703.1 | n/i | n/i | 2.72s | 2.74s | n/i |
| c06_ctl | n/i | 126.9 | 14.6 | 173.8 | n/i | n/i | 32.0 | 46.7 | n/i |
| c07_ctl | n/i | 78.72s | 146.7 | 111.41s | n/i | n/i | 5.68s | 5.71s | n/i |
| c08_ctl | n/i | 78.38s | 123.7 | 13.94s | n/i | n/i | 5.63s | 5.68s | n/i |
| c09_ctl | n/i | 160.7 | 21.1 | 316.6 | n/i | n/i | 50.8 | 100.4 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – | – | – |

## Failures, mismatches and documented differences (≠)

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| temporal-sf1 | ladybug4j | custom/decimal/dc5 | error | UnsupportedFeatureError: LBJ-binder-unsupported-types: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): FLOOR over [DECIMAL] |
| temporal-sf1 | ladybug4j-bolt | custom/decimal/dc5 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): FLOOR over [DECIMAL] |
| temporal-sf10 | ladybug4j | custom/decimal/dc5 | error | UnsupportedFeatureError: LBJ-binder-unsupported-types: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): FLOOR over [DECIMAL] |
| temporal-sf10 | ladybug4j-bolt | custom/decimal/dc5 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): FLOOR over [DECIMAL] |
