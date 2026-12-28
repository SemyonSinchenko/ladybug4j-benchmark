# Run `aws-all2-temporal`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (2dc6e05, codegen interpreted)', 'ladybug4j-bolt': '0.1.0 (2dc6e05)', 'ladybug4j-eager': '0.1.0 (2dc6e05, codegen eager)', 'lance-csr': None, 'neo4j-community': None, 'relate': None, 'relate-bolt': None}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}
- Merged from runs ['aws-l4j2-temporal', 'aws-temporal1'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## temporal-sf1 — custom/temporal

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| a01 | n/i | 7.1 | 3.3 | n/i | n/i | n/i | 9.1 | 9.9 | 11.7 |
| a02 | n/i | 5.8 | 2.0 | n/i | n/i | n/i | 5.7 | 9.4 | 9.3 |
| a03 | n/i | 24.2 | 2.5 | n/i | n/i | n/i | 12.5 | 16.0 | 12.4 |
| a04 | n/i | 108.0 | 2.8 | n/i | n/i | n/i | 7.1 | 8.2 | 9.6 |
| a05 | n/i | 267.6 | 8.9 | n/i | n/i | n/i | 6.1 | 5.4 | 6.3 |
| a06 | n/i | 26.0 | 3.6 | n/i | n/i | n/i | 14.4 | 11.5 | 10.7 |
| a07 | n/i | 7.5 | 3.1 | n/i | n/i | n/i | 3.6 | 4.2 | 5.8 |
| a08 | n/i | 20.5 | 3.7 | n/i | n/i | n/i | 10.7 | 10.2 | 19.0 |
| a09 | n/i | 32.2 | 6.4 | n/i | n/i | n/i | 15.8 | 15.2 | 45.3 |
| a10 | n/i | 25.7 | 4.9 | n/i | n/i | n/i | 17.6 | 9.2 | 23.4 |
| a11 | n/i | 3.5 | 1.2 | n/i | n/i | n/i | 1.9 | 4.4 | 3.8 |
| a12 | n/i | 3.0 | 1.2 | n/i | n/i | n/i | 1.9 | 1.5 | 2.0 |
| a13 | n/i | 3.1 | 1.1 | n/i | n/i | n/i | 1.9 | 1.5 | 1.9 |
| a14 | n/i | 4.2 | 2.9 | n/i | n/i | n/i | 4.2 | 4.6 | 5.3 |
| a15 | n/i | 5.9 | 3.3 | n/i | n/i | n/i | 2.7 | 2.4 | 2.8 |
| b01 | n/i | 565.8 | 64.1 | n/i | n/i | n/i | 11.5 | 12.1 | 10.5 |
| b02 | n/i | 1.76s | 66.2 | n/i | n/i | n/i | 271.9 | 265.1 | 288.2 |
| c01 | n/i | 5.23s | 12.9 | n/i | n/i | n/i | 151.2 | 151.7 | 149.3 |
| c02 | n/i | 5.10s | 12.9 | n/i | n/i | n/i | 147.6 | 147.5 | 145.4 |
| c03 | n/i | 79.8 | 3.9 | n/i | n/i | n/i | 5.2 | 5.1 | 5.8 |
| c04 | n/i | 8.00s | 22.8 | n/i | n/i | n/i | 150.5 | 148.5 | 146.5 |
| c05 | n/i | 7.60s | 22.0 | n/i | n/i | n/i | 150.7 | 150.1 | 148.2 |
| c06 | n/i | 109.5 | 5.8 | n/i | n/i | n/i | 4.4 | 4.8 | 5.1 |
| c07 | n/i | 12.73s | 30.1 | n/i | n/i | n/i | 150.0 | 149.0 | 146.6 |
| c08 | n/i | 12.79s | 29.8 | n/i | n/i | n/i | 151.4 | 149.5 | 148.1 |
| c09 | n/i | 175.9 | 8.1 | n/i | n/i | n/i | 4.9 | 4.3 | 5.3 |
| a01_ctl | n/i | 41.4 | 7.9 | n/i | n/i | n/i | 24.3 | 23.5 | 63.4 |
| a02_ctl | n/i | 5.1 | 2.2 | n/i | n/i | n/i | 7.6 | 9.4 | 7.6 |
| a03_ctl | n/i | 41.4 | 2.3 | n/i | n/i | n/i | 14.5 | 12.5 | 13.1 |
| a04_ctl | n/i | 15.0 | 2.6 | n/i | n/i | n/i | 5.8 | 8.3 | 7.5 |
| a05_ctl | n/i | 4.3 | 2.1 | n/i | n/i | n/i | 6.1 | 7.6 | 7.6 |
| a06_ctl | n/i | 21.1 | 4.4 | n/i | n/i | n/i | 27.0 | 19.2 | 22.6 |
| a07_ctl | n/i | 50.1 | 8.1 | n/i | n/i | n/i | 21.3 | 20.3 | 60.9 |
| a08_ctl | n/i | 27.0 | 5.4 | n/i | n/i | n/i | 26.2 | 21.3 | 43.6 |
| a09_ctl | n/i | 16.0 | 4.8 | n/i | n/i | n/i | 13.4 | 13.8 | 43.5 |
| a10_ctl | n/i | 18.8 | 4.7 | n/i | n/i | n/i | 14.8 | 14.6 | 45.4 |
| a11_ctl | n/i | 36.4 | 1.1 | n/i | n/i | n/i | 3.9 | 3.6 | 3.7 |
| a12_ctl | n/i | 36.5 | 1.1 | n/i | n/i | n/i | 3.7 | 3.0 | 3.9 |
| a13_ctl | n/i | 36.4 | 1.1 | n/i | n/i | n/i | 3.5 | 3.6 | 3.6 |
| a14_ctl | n/i | 293.8 | 52.0 | n/i | n/i | n/i | 46.3 | 24.7 | 23.7 |
| a15_ctl | n/i | 37.7 | 2.8 | n/i | n/i | n/i | 8.1 | 7.7 | 8.7 |
| b01_ctl | n/i | 28.2 | 47.2 | n/i | n/i | n/i | 40.1 | 38.9 | 29.5 |
| b02_ctl | n/i | 451.2 | 140.8 | n/i | n/i | n/i | 431.0 | 444.8 | 442.8 |
| c01_ctl | n/i | 3.12s | 8.6 | n/i | n/i | n/i | 515.0 | 520.3 | 516.8 |
| c02_ctl | n/i | 3.12s | 8.2 | n/i | n/i | n/i | 511.2 | 517.3 | 509.4 |
| c03_ctl | n/i | 43.7 | 3.6 | n/i | n/i | n/i | 10.9 | 11.7 | 15.2 |
| c04_ctl | n/i | 4.32s | 13.7 | n/i | n/i | n/i | 1.01s | 1.03s | 992.7 |
| c05_ctl | n/i | 4.32s | 11.4 | n/i | n/i | n/i | 1.01s | 1.02s | 1.01s |
| c06_ctl | n/i | 58.2 | 6.8 | n/i | n/i | n/i | 19.6 | 20.3 | 31.5 |
| c07_ctl | n/i | 5.83s | 30.6 | n/i | n/i | n/i | 1.96s | 1.98s | 2.05s |
| c08_ctl | n/i | 5.81s | 26.3 | n/i | n/i | n/i | 1.93s | 1.98s | 2.05s |
| c09_ctl | n/i | 85.1 | 10.8 | n/i | n/i | n/i | 37.3 | 36.8 | 61.4 |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – | – | – |

## temporal-sf10 — custom/temporal

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| a01 | n/i | 30.7 | 9.6 | n/i | n/i | n/i | 22.2 | 20.3 | 33.7 |
| a02 | n/i | 30.1 | 4.7 | n/i | n/i | n/i | 23.9 | 20.4 | 21.2 |
| a03 | n/i | 187.9 | 6.9 | n/i | n/i | n/i | 77.6 | 73.8 | 74.5 |
| a04 | n/i | 117.1 | 8.4 | n/i | n/i | n/i | 39.8 | 37.5 | 47.0 |
| a05 | n/i | 2.23s | 38.7 | n/i | n/i | n/i | 29.3 | 22.5 | 22.6 |
| a06 | n/i | 212.1 | 9.9 | n/i | n/i | n/i | 85.6 | 59.5 | 62.1 |
| a07 | n/i | 31.1 | 7.9 | n/i | n/i | n/i | 16.3 | 15.6 | 28.8 |
| a08 | n/i | 145.0 | 13.6 | n/i | n/i | n/i | 75.8 | 66.7 | 124.2 |
| a09 | n/i | 253.1 | 17.9 | n/i | n/i | n/i | 142.5 | 134.8 | 436.1 |
| a10 | n/i | 184.5 | 18.3 | n/i | n/i | n/i | 142.9 | 66.2 | 177.4 |
| a11 | n/i | 14.5 | 2.2 | n/i | n/i | n/i | 10.2 | 9.1 | 9.0 |
| a12 | n/i | 11.4 | 2.2 | n/i | n/i | n/i | 8.5 | 7.4 | 7.1 |
| a13 | n/i | 10.4 | 2.0 | n/i | n/i | n/i | 8.7 | 6.9 | 7.9 |
| a14 | n/i | 13.6 | 7.4 | n/i | n/i | n/i | 11.4 | 9.3 | 9.6 |
| a15 | n/i | 30.1 | 7.7 | n/i | n/i | n/i | 12.9 | 11.5 | 11.2 |
| b01 | n/i | 5.15s | 291.6 | n/i | n/i | n/i | 100.4 | 88.9 | 87.5 |
| b02 | n/i | 16.20s | 357.2 | n/i | n/i | n/i | 2.81s | 2.82s | 3.05s |
| c01 | n/i | 56.65s | 102.1 | n/i | n/i | n/i | 2.33s | 2.34s | 2.38s |
| c02 | n/i | 56.43s | 84.4 | n/i | n/i | n/i | 2.35s | 2.32s | 2.36s |
| c03 | n/i | 129.0 | 10.6 | n/i | n/i | n/i | 17.5 | 18.5 | 19.0 |
| c04 | n/i | 94.33s | 128.5 | n/i | n/i | n/i | 2.36s | 2.34s | 2.38s |
| c05 | n/i | 94.59s | 126.9 | n/i | n/i | n/i | 2.41s | 2.39s | 2.43s |
| c06 | n/i | 196.7 | 14.7 | n/i | n/i | n/i | 20.5 | 17.1 | 17.7 |
| c07 | n/i | 159.53s | 243.6 | n/i | n/i | n/i | 2.47s | 2.35s | 2.36s |
| c08 | n/i | 165.61s | 241.6 | n/i | n/i | n/i | 2.44s | 2.40s | 2.40s |
| c09 | n/i | 285.9 | 18.8 | n/i | n/i | n/i | 22.8 | 17.0 | 17.8 |
| a01_ctl | n/i | 333.7 | 21.5 | n/i | n/i | n/i | 180.2 | 177.1 | 504.3 |
| a02_ctl | n/i | 27.5 | 6.9 | n/i | n/i | n/i | 42.6 | 43.0 | 44.9 |
| a03_ctl | n/i | 322.8 | 6.8 | n/i | n/i | n/i | 99.2 | 94.9 | 96.0 |
| a04_ctl | n/i | 109.4 | 8.3 | n/i | n/i | n/i | 32.4 | 35.1 | 46.3 |
| a05_ctl | n/i | 26.7 | 6.9 | n/i | n/i | n/i | 41.8 | 42.8 | 43.8 |
| a06_ctl | n/i | 148.9 | 16.1 | n/i | n/i | n/i | 215.1 | 122.9 | 138.6 |
| a07_ctl | n/i | 403.0 | 22.1 | n/i | n/i | n/i | 188.0 | 172.7 | 513.0 |
| a08_ctl | n/i | 198.8 | 17.3 | n/i | n/i | n/i | 230.4 | 175.9 | 357.1 |
| a09_ctl | n/i | 117.6 | 13.0 | n/i | n/i | n/i | 122.9 | 124.0 | 408.9 |
| a10_ctl | n/i | 143.1 | 12.7 | n/i | n/i | n/i | 134.7 | 128.5 | 433.2 |
| a11_ctl | n/i | 287.6 | 2.8 | n/i | n/i | n/i | 26.2 | 22.0 | 21.6 |
| a12_ctl | n/i | 288.0 | 2.8 | n/i | n/i | n/i | 25.9 | 20.9 | 20.5 |
| a13_ctl | n/i | 288.1 | 2.8 | n/i | n/i | n/i | 26.1 | 20.9 | 21.3 |
| a14_ctl | n/i | 2.66s | 215.1 | n/i | n/i | n/i | 384.3 | 194.7 | 194.9 |
| a15_ctl | n/i | 299.8 | 9.3 | n/i | n/i | n/i | 64.9 | 64.2 | 62.7 |
| b01_ctl | n/i | 212.9 | 194.2 | n/i | n/i | n/i | 326.3 | 148.4 | 151.2 |
| b02_ctl | n/i | 4.66s | 1.16s | n/i | n/i | n/i | 4.27s | 4.51s | 4.59s |
| c01_ctl | n/i | 35.13s | 28.0 | n/i | n/i | n/i | 6.04s | 6.02s | 6.13s |
| c02_ctl | n/i | 34.88s | 26.6 | n/i | n/i | n/i | 6.00s | 5.99s | 6.10s |
| c03_ctl | n/i | 90.8 | 8.6 | n/i | n/i | n/i | 23.2 | 24.0 | 28.8 |
| c04_ctl | n/i | 52.47s | 65.0 | n/i | n/i | n/i | 12.83s | 12.78s | 13.01s |
| c05_ctl | n/i | 52.72s | 57.7 | n/i | n/i | n/i | 13.00s | 12.78s | 13.00s |
| c06_ctl | n/i | 126.9 | 14.6 | n/i | n/i | n/i | 31.5 | 32.9 | 45.9 |
| c07_ctl | n/i | 78.72s | 146.7 | n/i | n/i | n/i | 24.36s | 24.15s | 24.65s |
| c08_ctl | n/i | 78.38s | 123.7 | n/i | n/i | n/i | 24.35s | 24.00s | 24.64s |
| c09_ctl | n/i | 160.7 | 21.1 | n/i | n/i | n/i | 51.7 | 51.4 | 85.8 |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – | – | – |

