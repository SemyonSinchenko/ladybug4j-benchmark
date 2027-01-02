# Run `aws-all9-temporal`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (92c580d, codegen adaptive)', 'ladybug4j-bolt': '0.1.0 (92c580d)', 'lance-csr': '0.21.0', 'neo4j-community': None, 'neug': None, 'relate': None, 'relate-bolt': None}
- Git: {'sha': '5d57f6eed42e1e8592c70f7461acc979a9eedecc', 'dirty': True}
- Merged from runs ['aws-l4j4-temporal', 'aws-all8-temporal'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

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
| a01 | n/i | 7.1 | 3.3 | 20.4 | n/i | n/i | 9.4 | 19.1 | n/i |
| a02 | n/i | 5.8 | 2.0 | 11.5 | n/i | n/i | 9.9 | 8.8 | n/i |
| a03 | n/i | 24.2 | 2.5 | 25.1 | n/i | n/i | 15.0 | 17.2 | n/i |
| a04 | n/i | 108.0 | 2.8 | 25.6 | n/i | n/i | 8.3 | 9.0 | n/i |
| a05 | n/i | 267.6 | 8.9 | 11.7 | n/i | n/i | 6.5 | 6.1 | n/i |
| a06 | n/i | 26.0 | 3.6 | 21.7 | n/i | n/i | 15.5 | 11.5 | n/i |
| a07 | n/i | 7.5 | 3.1 | 17.9 | n/i | n/i | 19.3 | 6.9 | n/i |
| a08 | n/i | 20.5 | 3.7 | 41.5 | n/i | n/i | 11.2 | 19.6 | n/i |
| a09 | n/i | 32.2 | 6.4 | 39.9 | n/i | n/i | 15.4 | 46.2 | n/i |
| a10 | n/i | 25.7 | 4.9 | 44.6 | n/i | n/i | 15.3 | 29.2 | n/i |
| a11 | n/i | 3.5 | 1.2 | 13.1 | n/i | n/i | 2.2 | 2.2 | n/i |
| a12 | n/i | 3.0 | 1.2 | 14.4 | n/i | n/i | 1.8 | 1.5 | n/i |
| a13 | n/i | 3.1 | 1.1 | 10.7 | n/i | n/i | 1.4 | 1.7 | n/i |
| a14 | n/i | 4.2 | 2.9 | 27.4 | n/i | n/i | 4.6 | 4.2 | n/i |
| a15 | n/i | 5.9 | 3.3 | 16.8 | n/i | n/i | 3.0 | 2.7 | n/i |
| b01 | n/i | 565.8 | 64.1 | 64.0 | n/i | n/i | 14.8 | 12.8 | n/i |
| b02 | n/i | 1.76s | 66.2 | 54.1 | n/i | n/i | 269.5 | 301.4 | n/i |
| c01 | n/i | 5.23s | 12.9 | 460.0 | n/i | n/i | 150.3 | 153.6 | n/i |
| c02 | n/i | 5.10s | 12.9 | 433.1 | n/i | n/i | 147.4 | 149.5 | n/i |
| c03 | n/i | 79.8 | 3.9 | 292.1 | n/i | n/i | 6.1 | 5.8 | n/i |
| c04 | n/i | 8.00s | 22.8 | 767.0 | n/i | n/i | 149.9 | 152.3 | n/i |
| c05 | n/i | 7.60s | 22.0 | 774.0 | n/i | n/i | 150.6 | 152.0 | n/i |
| c06 | n/i | 109.5 | 5.8 | 366.4 | n/i | n/i | 5.4 | 5.3 | n/i |
| c07 | n/i | 12.73s | 30.1 | 1.10s | n/i | n/i | 150.6 | 150.9 | n/i |
| c08 | n/i | 12.79s | 29.8 | 1.10s | n/i | n/i | 151.3 | 153.2 | n/i |
| c09 | n/i | 175.9 | 8.1 | 404.9 | n/i | n/i | 4.7 | 5.5 | n/i |
| a01_ctl | n/i | 41.4 | 7.9 | 45.9 | n/i | n/i | 23.5 | 65.9 | n/i |
| a02_ctl | n/i | 5.1 | 2.2 | 4.1 | n/i | n/i | 8.9 | 8.5 | n/i |
| a03_ctl | n/i | 41.4 | 2.3 | 15.3 | n/i | n/i | 14.5 | 14.2 | n/i |
| a04_ctl | n/i | 15.0 | 2.6 | 23.3 | n/i | n/i | 7.3 | 8.4 | n/i |
| a05_ctl | n/i | 4.3 | 2.1 | 4.6 | n/i | n/i | 9.2 | 7.0 | n/i |
| a06_ctl | n/i | 21.1 | 4.4 | 22.8 | n/i | n/i | 19.7 | 22.8 | n/i |
| a07_ctl | n/i | 50.1 | 8.1 | 44.6 | n/i | n/i | 21.6 | 61.3 | n/i |
| a08_ctl | n/i | 27.0 | 5.4 | 74.4 | n/i | n/i | 24.5 | 45.1 | n/i |
| a09_ctl | n/i | 16.0 | 4.8 | 22.0 | n/i | n/i | 13.5 | 44.2 | n/i |
| a10_ctl | n/i | 18.8 | 4.7 | 22.2 | n/i | n/i | 13.9 | 44.9 | n/i |
| a11_ctl | n/i | 36.4 | 1.1 | 15.1 | n/i | n/i | 3.6 | 3.7 | n/i |
| a12_ctl | n/i | 36.5 | 1.1 | 13.2 | n/i | n/i | 3.5 | 3.4 | n/i |
| a13_ctl | n/i | 36.4 | 1.1 | 14.2 | n/i | n/i | 3.8 | 4.0 | n/i |
| a14_ctl | n/i | 293.8 | 52.0 | 64.6 | n/i | n/i | 27.7 | 27.3 | n/i |
| a15_ctl | n/i | 37.7 | 2.8 | 14.2 | n/i | n/i | 10.3 | 10.7 | n/i |
| b01_ctl | n/i | 28.2 | 47.2 | 56.2 | n/i | n/i | 21.1 | 23.4 | n/i |
| b02_ctl | n/i | 451.2 | 140.8 | 215.5 | n/i | n/i | 441.3 | 446.5 | n/i |
| c01_ctl | n/i | 3.12s | 8.6 | 510.7 | n/i | n/i | 9.1 | 10.2 | n/i |
| c02_ctl | n/i | 3.12s | 8.2 | 487.8 | n/i | n/i | 4.4 | 5.2 | n/i |
| c03_ctl | n/i | 43.7 | 3.6 | 130.8 | n/i | n/i | 13.3 | 12.7 | n/i |
| c04_ctl | n/i | 4.32s | 13.7 | 1.44s | n/i | n/i | 169.0 | 167.1 | n/i |
| c05_ctl | n/i | 4.32s | 11.4 | 88.5 | n/i | n/i | 158.8 | 155.1 | n/i |
| c06_ctl | n/i | 58.2 | 6.8 | 39.2 | n/i | n/i | 21.8 | 33.2 | n/i |
| c07_ctl | n/i | 5.83s | 30.6 | 3.09s | n/i | n/i | 578.6 | 575.3 | n/i |
| c08_ctl | n/i | 5.81s | 26.3 | 1.11s | n/i | n/i | 554.6 | 538.9 | n/i |
| c09_ctl | n/i | 85.1 | 10.8 | 55.5 | n/i | n/i | 39.1 | 63.3 | n/i |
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
| a01 | n/i | 30.7 | 9.6 | 239.4 | n/i | n/i | 21.6 | 34.7 | n/i |
| a02 | n/i | 30.1 | 4.7 | 68.2 | n/i | n/i | 20.2 | 20.7 | n/i |
| a03 | n/i | 187.9 | 6.9 | 197.8 | n/i | n/i | 76.9 | 71.9 | n/i |
| a04 | n/i | 117.1 | 8.4 | 198.8 | n/i | n/i | 38.2 | 45.7 | n/i |
| a05 | n/i | 2.23s | 38.7 | 115.2 | n/i | n/i | 32.1 | 29.5 | n/i |
| a06 | n/i | 212.1 | 9.9 | 162.4 | n/i | n/i | 67.2 | 69.6 | n/i |
| a07 | n/i | 31.1 | 7.9 | 241.1 | n/i | n/i | 15.5 | 28.4 | n/i |
| a08 | n/i | 145.0 | 13.6 | 382.0 | n/i | n/i | 59.6 | 126.9 | n/i |
| a09 | n/i | 253.1 | 17.9 | 326.7 | n/i | n/i | 141.6 | 385.5 | n/i |
| a10 | n/i | 184.5 | 18.3 | 383.4 | n/i | n/i | 77.0 | 179.7 | n/i |
| a11 | n/i | 14.5 | 2.2 | 224.8 | n/i | n/i | 8.8 | 8.7 | n/i |
| a12 | n/i | 11.4 | 2.2 | 104.1 | n/i | n/i | 6.1 | 7.9 | n/i |
| a13 | n/i | 10.4 | 2.0 | 78.1 | n/i | n/i | 5.0 | 5.5 | n/i |
| a14 | n/i | 13.6 | 7.4 | 247.7 | n/i | n/i | 8.3 | 8.1 | n/i |
| a15 | n/i | 30.1 | 7.7 | 266.8 | n/i | n/i | 12.8 | 12.1 | n/i |
| b01 | n/i | 5.15s | 291.6 | 764.8 | n/i | n/i | 95.1 | 96.3 | n/i |
| b02 | n/i | 16.20s | 357.2 | 907.6 | n/i | n/i | 2.98s | 2.98s | n/i |
| c01 | n/i | 56.65s | 102.1 | 9.19s | n/i | n/i | 2.37s | 2.45s | n/i |
| c02 | n/i | 56.43s | 84.4 | 9.25s | n/i | n/i | 2.37s | 2.39s | n/i |
| c03 | n/i | 129.0 | 10.6 | 1.15s | n/i | n/i | 19.8 | 22.2 | n/i |
| c04 | n/i | 94.33s | 128.5 | 17.62s | n/i | n/i | 2.41s | 2.43s | n/i |
| c05 | n/i | 94.59s | 126.9 | 17.59s | n/i | n/i | 2.44s | 2.50s | n/i |
| c06 | n/i | 196.7 | 14.7 | 1.64s | n/i | n/i | 17.9 | 18.4 | n/i |
| c07 | n/i | 159.53s | 243.6 | 24.49s | n/i | n/i | 2.37s | 2.41s | n/i |
| c08 | n/i | 165.61s | 241.6 | 24.55s | n/i | n/i | 2.45s | 2.52s | n/i |
| c09 | n/i | 285.9 | 18.8 | 1.64s | n/i | n/i | 17.8 | 17.9 | n/i |
| a01_ctl | n/i | 333.7 | 21.5 | 215.6 | n/i | n/i | 179.2 | 501.1 | n/i |
| a02_ctl | n/i | 27.5 | 6.9 | 33.0 | n/i | n/i | 43.1 | 44.0 | n/i |
| a03_ctl | n/i | 322.8 | 6.8 | 123.0 | n/i | n/i | 100.7 | 91.2 | n/i |
| a04_ctl | n/i | 109.4 | 8.3 | 183.1 | n/i | n/i | 35.0 | 44.0 | n/i |
| a05_ctl | n/i | 26.7 | 6.9 | 36.9 | n/i | n/i | 43.8 | 44.4 | n/i |
| a06_ctl | n/i | 148.9 | 16.1 | 167.6 | n/i | n/i | 127.9 | 137.7 | n/i |
| a07_ctl | n/i | 403.0 | 22.1 | 268.3 | n/i | n/i | 182.0 | 502.1 | n/i |
| a08_ctl | n/i | 198.8 | 17.3 | 678.7 | n/i | n/i | 152.0 | 335.6 | n/i |
| a09_ctl | n/i | 117.6 | 13.0 | 148.0 | n/i | n/i | 128.2 | 361.4 | n/i |
| a10_ctl | n/i | 143.1 | 12.7 | 151.6 | n/i | n/i | 131.9 | 389.2 | n/i |
| a11_ctl | n/i | 287.6 | 2.8 | 177.1 | n/i | n/i | 23.2 | 27.5 | n/i |
| a12_ctl | n/i | 288.0 | 2.8 | 178.3 | n/i | n/i | 22.6 | 24.6 | n/i |
| a13_ctl | n/i | 288.1 | 2.8 | 176.9 | n/i | n/i | 23.5 | 24.5 | n/i |
| a14_ctl | n/i | 2.66s | 215.1 | 712.3 | n/i | n/i | 215.1 | 217.9 | n/i |
| a15_ctl | n/i | 299.8 | 9.3 | 189.8 | n/i | n/i | 62.6 | 64.3 | n/i |
| b01_ctl | n/i | 212.9 | 194.2 | 665.5 | n/i | n/i | 184.7 | 174.2 | n/i |
| b02_ctl | n/i | 4.66s | 1.16s | 2.85s | n/i | n/i | 4.55s | 4.67s | n/i |
| c01_ctl | n/i | 35.13s | 28.0 | 12.02s | n/i | n/i | 60.4 | 62.7 | n/i |
| c02_ctl | n/i | 34.88s | 26.6 | 12.00s | n/i | n/i | 33.5 | 34.6 | n/i |
| c03_ctl | n/i | 90.8 | 8.6 | 658.9 | n/i | n/i | 16.5 | 23.1 | n/i |
| c04_ctl | n/i | 52.47s | 65.0 | 41.00s | n/i | n/i | 2.85s | 2.79s | n/i |
| c05_ctl | n/i | 52.72s | 57.7 | 703.1 | n/i | n/i | 2.77s | 2.80s | n/i |
| c06_ctl | n/i | 126.9 | 14.6 | 173.8 | n/i | n/i | 32.3 | 56.2 | n/i |
| c07_ctl | n/i | 78.72s | 146.7 | 111.41s | n/i | n/i | 5.81s | 5.84s | n/i |
| c08_ctl | n/i | 78.38s | 123.7 | 13.94s | n/i | n/i | 5.71s | 5.69s | n/i |
| c09_ctl | n/i | 160.7 | 21.1 | 316.6 | n/i | n/i | 53.5 | 95.0 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| temporal-sf1 | ladybug4j | custom/decimal/dc5 | error | UnsupportedFeatureError: LBJ-binder-unsupported-types: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): FLOOR over [DECIMAL] |
| temporal-sf1 | ladybug4j-bolt | custom/decimal/dc5 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): FLOOR over [DECIMAL] |
| temporal-sf10 | ladybug4j | custom/decimal/dc5 | error | UnsupportedFeatureError: LBJ-binder-unsupported-types: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): FLOOR over [DECIMAL] |
| temporal-sf10 | ladybug4j-bolt | custom/decimal/dc5 | error | BoltError: Neo4j error `Neo.ClientError.Statement.UnsupportedOperationError`: unsupported feature: binder.UnsupportedTypes (LBJ-binder-unsupported-types): FLOOR over [DECIMAL] |
