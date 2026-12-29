# Run `aws-all4-temporal`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (86912b8, codegen interpreted)', 'ladybug4j-bolt': '0.1.0 (86912b8)', 'ladybug4j-eager': '0.1.0 (86912b8, codegen eager)', 'lance-csr': None, 'neo4j-community': None, 'relate': None, 'relate-bolt': None}
- Git: {'sha': '3e038b2500adda1a499e0c48b19bf91ba1deb17e', 'dirty': True}
- Merged from runs ['aws-l4j3-temporal', 'aws-all2-temporal'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## temporal-sf1 — custom/temporal

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| a01 | n/i | 7.1 | 3.3 | n/i | n/i | n/i | 8.7 | 13.5 | 10.7 |
| a02 | n/i | 5.8 | 2.0 | n/i | n/i | n/i | 7.4 | 6.9 | 8.0 |
| a03 | n/i | 24.2 | 2.5 | n/i | n/i | n/i | 15.3 | 14.9 | 13.8 |
| a04 | n/i | 108.0 | 2.8 | n/i | n/i | n/i | 7.5 | 10.3 | 8.0 |
| a05 | n/i | 267.6 | 8.9 | n/i | n/i | n/i | 6.0 | 17.1 | 5.0 |
| a06 | n/i | 26.0 | 3.6 | n/i | n/i | n/i | 16.1 | 10.3 | 10.2 |
| a07 | n/i | 7.5 | 3.1 | n/i | n/i | n/i | 3.7 | 4.3 | 11.0 |
| a08 | n/i | 20.5 | 3.7 | n/i | n/i | n/i | 11.2 | 10.2 | 19.1 |
| a09 | n/i | 32.2 | 6.4 | n/i | n/i | n/i | 15.7 | 14.8 | 45.9 |
| a10 | n/i | 25.7 | 4.9 | n/i | n/i | n/i | 15.6 | 9.2 | 23.1 |
| a11 | n/i | 3.5 | 1.2 | n/i | n/i | n/i | 1.7 | 8.2 | 8.8 |
| a12 | n/i | 3.0 | 1.2 | n/i | n/i | n/i | 1.8 | 1.7 | 2.1 |
| a13 | n/i | 3.1 | 1.1 | n/i | n/i | n/i | 1.7 | 1.6 | 2.0 |
| a14 | n/i | 4.2 | 2.9 | n/i | n/i | n/i | 3.6 | 4.7 | 5.0 |
| a15 | n/i | 5.9 | 3.3 | n/i | n/i | n/i | 2.6 | 2.6 | 2.8 |
| b01 | n/i | 565.8 | 64.1 | n/i | n/i | n/i | 16.0 | 11.6 | 11.8 |
| b02 | n/i | 1.76s | 66.2 | n/i | n/i | n/i | 256.4 | 293.2 | 287.3 |
| c01 | n/i | 5.23s | 12.9 | n/i | n/i | n/i | 152.6 | 152.4 | 149.0 |
| c02 | n/i | 5.10s | 12.9 | n/i | n/i | n/i | 148.1 | 148.1 | 146.8 |
| c03 | n/i | 79.8 | 3.9 | n/i | n/i | n/i | 4.7 | 5.1 | 5.3 |
| c04 | n/i | 8.00s | 22.8 | n/i | n/i | n/i | 150.4 | 150.2 | 148.8 |
| c05 | n/i | 7.60s | 22.0 | n/i | n/i | n/i | 151.9 | 151.5 | 150.0 |
| c06 | n/i | 109.5 | 5.8 | n/i | n/i | n/i | 4.6 | 4.6 | 4.3 |
| c07 | n/i | 12.73s | 30.1 | n/i | n/i | n/i | 149.8 | 149.9 | 148.8 |
| c08 | n/i | 12.79s | 29.8 | n/i | n/i | n/i | 152.1 | 149.9 | 150.8 |
| c09 | n/i | 175.9 | 8.1 | n/i | n/i | n/i | 4.4 | 4.5 | 5.0 |
| a01_ctl | n/i | 41.4 | 7.9 | n/i | n/i | n/i | 23.8 | 22.3 | 66.1 |
| a02_ctl | n/i | 5.1 | 2.2 | n/i | n/i | n/i | 7.8 | 8.1 | 9.2 |
| a03_ctl | n/i | 41.4 | 2.3 | n/i | n/i | n/i | 14.6 | 13.3 | 12.9 |
| a04_ctl | n/i | 15.0 | 2.6 | n/i | n/i | n/i | 6.4 | 8.2 | 9.1 |
| a05_ctl | n/i | 4.3 | 2.1 | n/i | n/i | n/i | 6.1 | 8.3 | 8.0 |
| a06_ctl | n/i | 21.1 | 4.4 | n/i | n/i | n/i | 24.9 | 19.8 | 19.6 |
| a07_ctl | n/i | 50.1 | 8.1 | n/i | n/i | n/i | 20.8 | 21.2 | 61.9 |
| a08_ctl | n/i | 27.0 | 5.4 | n/i | n/i | n/i | 22.2 | 17.5 | 40.4 |
| a09_ctl | n/i | 16.0 | 4.8 | n/i | n/i | n/i | 13.5 | 13.3 | 44.3 |
| a10_ctl | n/i | 18.8 | 4.7 | n/i | n/i | n/i | 13.4 | 14.1 | 45.2 |
| a11_ctl | n/i | 36.4 | 1.1 | n/i | n/i | n/i | 3.8 | 3.2 | 3.5 |
| a12_ctl | n/i | 36.5 | 1.1 | n/i | n/i | n/i | 3.7 | 3.2 | 3.8 |
| a13_ctl | n/i | 36.4 | 1.1 | n/i | n/i | n/i | 3.9 | 3.5 | 3.6 |
| a14_ctl | n/i | 293.8 | 52.0 | n/i | n/i | n/i | 44.3 | 23.8 | 24.3 |
| a15_ctl | n/i | 37.7 | 2.8 | n/i | n/i | n/i | 9.2 | 8.7 | 8.7 |
| b01_ctl | n/i | 28.2 | 47.2 | n/i | n/i | n/i | 37.9 | 28.0 | 28.4 |
| b02_ctl | n/i | 451.2 | 140.8 | n/i | n/i | n/i | 441.4 | 439.9 | 422.2 |
| c01_ctl | n/i | 3.12s | 8.6 | n/i | n/i | n/i | 505.4 | 514.8 | 520.6 |
| c02_ctl | n/i | 3.12s | 8.2 | n/i | n/i | n/i | 501.5 | 518.5 | 518.1 |
| c03_ctl | n/i | 43.7 | 3.6 | n/i | n/i | n/i | 11.0 | 12.1 | 15.5 |
| c04_ctl | n/i | 4.32s | 13.7 | n/i | n/i | n/i | 994.2 | 1.01s | 1.01s |
| c05_ctl | n/i | 4.32s | 11.4 | n/i | n/i | n/i | 985.1 | 1.01s | 1.02s |
| c06_ctl | n/i | 58.2 | 6.8 | n/i | n/i | n/i | 19.3 | 20.2 | 32.0 |
| c07_ctl | n/i | 5.83s | 30.6 | n/i | n/i | n/i | 1.97s | 1.97s | 2.09s |
| c08_ctl | n/i | 5.81s | 26.3 | n/i | n/i | n/i | 1.90s | 1.96s | 2.09s |
| c09_ctl | n/i | 85.1 | 10.8 | n/i | n/i | n/i | 35.5 | 37.4 | 63.2 |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – | – | – |

## temporal-sf10 — custom/temporal

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| a01 | n/i | 30.7 | 9.6 | n/i | n/i | n/i | 22.9 | 20.2 | 33.0 |
| a02 | n/i | 30.1 | 4.7 | n/i | n/i | n/i | 20.9 | 20.5 | 19.1 |
| a03 | n/i | 187.9 | 6.9 | n/i | n/i | n/i | 79.5 | 73.0 | 73.8 |
| a04 | n/i | 117.1 | 8.4 | n/i | n/i | n/i | 39.1 | 36.0 | 46.1 |
| a05 | n/i | 2.23s | 38.7 | n/i | n/i | n/i | 28.5 | 25.2 | 24.4 |
| a06 | n/i | 212.1 | 9.9 | n/i | n/i | n/i | 93.4 | 58.3 | 63.1 |
| a07 | n/i | 31.1 | 7.9 | n/i | n/i | n/i | 16.1 | 16.8 | 27.5 |
| a08 | n/i | 145.0 | 13.6 | n/i | n/i | n/i | 69.0 | 57.8 | 111.3 |
| a09 | n/i | 253.1 | 17.9 | n/i | n/i | n/i | 140.9 | 135.7 | 389.6 |
| a10 | n/i | 184.5 | 18.3 | n/i | n/i | n/i | 140.4 | 65.4 | 165.2 |
| a11 | n/i | 14.5 | 2.2 | n/i | n/i | n/i | 9.7 | 7.4 | 7.3 |
| a12 | n/i | 11.4 | 2.2 | n/i | n/i | n/i | 9.4 | 7.1 | 6.7 |
| a13 | n/i | 10.4 | 2.0 | n/i | n/i | n/i | 8.4 | 6.3 | 6.9 |
| a14 | n/i | 13.6 | 7.4 | n/i | n/i | n/i | 12.2 | 8.5 | 10.0 |
| a15 | n/i | 30.1 | 7.7 | n/i | n/i | n/i | 14.5 | 11.5 | 10.5 |
| b01 | n/i | 5.15s | 291.6 | n/i | n/i | n/i | 94.2 | 87.9 | 85.7 |
| b02 | n/i | 16.20s | 357.2 | n/i | n/i | n/i | 2.82s | 2.75s | 2.88s |
| c01 | n/i | 56.65s | 102.1 | n/i | n/i | n/i | 2.34s | 2.38s | 2.33s |
| c02 | n/i | 56.43s | 84.4 | n/i | n/i | n/i | 2.35s | 2.32s | 2.27s |
| c03 | n/i | 129.0 | 10.6 | n/i | n/i | n/i | 19.5 | 18.9 | 18.9 |
| c04 | n/i | 94.33s | 128.5 | n/i | n/i | n/i | 2.34s | 2.34s | 2.33s |
| c05 | n/i | 94.59s | 126.9 | n/i | n/i | n/i | 2.42s | 2.41s | 2.38s |
| c06 | n/i | 196.7 | 14.7 | n/i | n/i | n/i | 17.4 | 17.4 | 17.6 |
| c07 | n/i | 159.53s | 243.6 | n/i | n/i | n/i | 2.36s | 2.39s | 2.31s |
| c08 | n/i | 165.61s | 241.6 | n/i | n/i | n/i | 2.38s | 2.43s | 2.37s |
| c09 | n/i | 285.9 | 18.8 | n/i | n/i | n/i | 17.1 | 17.0 | 16.8 |
| a01_ctl | n/i | 333.7 | 21.5 | n/i | n/i | n/i | 183.8 | 181.3 | 490.3 |
| a02_ctl | n/i | 27.5 | 6.9 | n/i | n/i | n/i | 40.8 | 43.9 | 43.3 |
| a03_ctl | n/i | 322.8 | 6.8 | n/i | n/i | n/i | 97.6 | 92.7 | 93.5 |
| a04_ctl | n/i | 109.4 | 8.3 | n/i | n/i | n/i | 33.3 | 36.5 | 43.3 |
| a05_ctl | n/i | 26.7 | 6.9 | n/i | n/i | n/i | 40.3 | 44.2 | 42.4 |
| a06_ctl | n/i | 148.9 | 16.1 | n/i | n/i | n/i | 204.5 | 127.2 | 132.4 |
| a07_ctl | n/i | 403.0 | 22.1 | n/i | n/i | n/i | 186.0 | 178.4 | 489.9 |
| a08_ctl | n/i | 198.8 | 17.3 | n/i | n/i | n/i | 195.6 | 152.4 | 304.5 |
| a09_ctl | n/i | 117.6 | 13.0 | n/i | n/i | n/i | 123.3 | 124.5 | 385.3 |
| a10_ctl | n/i | 143.1 | 12.7 | n/i | n/i | n/i | 132.7 | 130.4 | 390.3 |
| a11_ctl | n/i | 287.6 | 2.8 | n/i | n/i | n/i | 26.2 | 20.5 | 20.9 |
| a12_ctl | n/i | 288.0 | 2.8 | n/i | n/i | n/i | 26.5 | 20.2 | 20.8 |
| a13_ctl | n/i | 288.1 | 2.8 | n/i | n/i | n/i | 26.2 | 20.6 | 21.2 |
| a14_ctl | n/i | 2.66s | 215.1 | n/i | n/i | n/i | 370.7 | 191.5 | 188.6 |
| a15_ctl | n/i | 299.8 | 9.3 | n/i | n/i | n/i | 65.3 | 61.5 | 61.1 |
| b01_ctl | n/i | 212.9 | 194.2 | n/i | n/i | n/i | 317.2 | 147.8 | 149.7 |
| b02_ctl | n/i | 4.66s | 1.16s | n/i | n/i | n/i | 4.36s | 4.36s | 4.43s |
| c01_ctl | n/i | 35.13s | 28.0 | n/i | n/i | n/i | 6.07s | 6.02s | 6.00s |
| c02_ctl | n/i | 34.88s | 26.6 | n/i | n/i | n/i | 6.01s | 5.91s | 5.95s |
| c03_ctl | n/i | 90.8 | 8.6 | n/i | n/i | n/i | 22.0 | 24.4 | 27.9 |
| c04_ctl | n/i | 52.47s | 65.0 | n/i | n/i | n/i | 12.74s | 12.56s | 12.71s |
| c05_ctl | n/i | 52.72s | 57.7 | n/i | n/i | n/i | 12.64s | 12.58s | 12.74s |
| c06_ctl | n/i | 126.9 | 14.6 | n/i | n/i | n/i | 31.5 | 31.3 | 43.7 |
| c07_ctl | n/i | 78.72s | 146.7 | n/i | n/i | n/i | 23.87s | 23.55s | 24.01s |
| c08_ctl | n/i | 78.38s | 123.7 | n/i | n/i | n/i | 23.78s | 23.50s | 23.83s |
| c09_ctl | n/i | 160.7 | 21.1 | n/i | n/i | n/i | 50.3 | 50.7 | 80.4 |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – | – | – |

