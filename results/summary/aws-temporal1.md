# Run `aws-temporal1`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## temporal-sf1 — custom/temporal

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt |
|---|---:|---:|---:|---:|---:|---:|
| a01 | n/i | 7.1 | 3.3 | n/i | n/i | n/i |
| a02 | n/i | 5.8 | 2.0 | n/i | n/i | n/i |
| a03 | n/i | 24.2 | 2.5 | n/i | n/i | n/i |
| a04 | n/i | 108.0 | 2.8 | n/i | n/i | n/i |
| a05 | n/i | 267.6 | 8.9 | n/i | n/i | n/i |
| a06 | n/i | 26.0 | 3.6 | n/i | n/i | n/i |
| a07 | n/i | 7.5 | 3.1 | n/i | n/i | n/i |
| a08 | n/i | 20.5 | 3.7 | n/i | n/i | n/i |
| a09 | n/i | 32.2 | 6.4 | n/i | n/i | n/i |
| a10 | n/i | 25.7 | 4.9 | n/i | n/i | n/i |
| a11 | n/i | 3.5 | 1.2 | n/i | n/i | n/i |
| a12 | n/i | 3.0 | 1.2 | n/i | n/i | n/i |
| a13 | n/i | 3.1 | 1.1 | n/i | n/i | n/i |
| a14 | n/i | 4.2 | 2.9 | n/i | n/i | n/i |
| a15 | n/i | 5.9 | 3.3 | n/i | n/i | n/i |
| b01 | n/i | 565.8 | 64.1 | n/i | n/i | n/i |
| b02 | n/i | 1.76s | 66.2 | n/i | n/i | n/i |
| c01 | n/i | 5.23s | 12.9 | n/i | n/i | n/i |
| c02 | n/i | 5.10s | 12.9 | n/i | n/i | n/i |
| c03 | n/i | 79.8 | 3.9 | n/i | n/i | n/i |
| c04 | n/i | 8.00s | 22.8 | n/i | n/i | n/i |
| c05 | n/i | 7.60s | 22.0 | n/i | n/i | n/i |
| c06 | n/i | 109.5 | 5.8 | n/i | n/i | n/i |
| c07 | n/i | 12.73s | 30.1 | n/i | n/i | n/i |
| c08 | n/i | 12.79s | 29.8 | n/i | n/i | n/i |
| c09 | n/i | 175.9 | 8.1 | n/i | n/i | n/i |
| a01_ctl | n/i | 41.4 | 7.9 | n/i | n/i | n/i |
| a02_ctl | n/i | 5.1 | 2.2 | n/i | n/i | n/i |
| a03_ctl | n/i | 41.4 | 2.3 | n/i | n/i | n/i |
| a04_ctl | n/i | 15.0 | 2.6 | n/i | n/i | n/i |
| a05_ctl | n/i | 4.3 | 2.1 | n/i | n/i | n/i |
| a06_ctl | n/i | 21.1 | 4.4 | n/i | n/i | n/i |
| a07_ctl | n/i | 50.1 | 8.1 | n/i | n/i | n/i |
| a08_ctl | n/i | 27.0 | 5.4 | n/i | n/i | n/i |
| a09_ctl | n/i | 16.0 | 4.8 | n/i | n/i | n/i |
| a10_ctl | n/i | 18.8 | 4.7 | n/i | n/i | n/i |
| a11_ctl | n/i | 36.4 | 1.1 | n/i | n/i | n/i |
| a12_ctl | n/i | 36.5 | 1.1 | n/i | n/i | n/i |
| a13_ctl | n/i | 36.4 | 1.1 | n/i | n/i | n/i |
| a14_ctl | n/i | 293.8 | 52.0 | n/i | n/i | n/i |
| a15_ctl | n/i | 37.7 | 2.8 | n/i | n/i | n/i |
| b01_ctl | n/i | 28.2 | 47.2 | n/i | n/i | n/i |
| b02_ctl | n/i | 451.2 | 140.8 | n/i | n/i | n/i |
| c01_ctl | n/i | 3.12s | 8.6 | n/i | n/i | n/i |
| c02_ctl | n/i | 3.12s | 8.2 | n/i | n/i | n/i |
| c03_ctl | n/i | 43.7 | 3.6 | n/i | n/i | n/i |
| c04_ctl | n/i | 4.32s | 13.7 | n/i | n/i | n/i |
| c05_ctl | n/i | 4.32s | 11.4 | n/i | n/i | n/i |
| c06_ctl | n/i | 58.2 | 6.8 | n/i | n/i | n/i |
| c07_ctl | n/i | 5.83s | 30.6 | n/i | n/i | n/i |
| c08_ctl | n/i | 5.81s | 26.3 | n/i | n/i | n/i |
| c09_ctl | n/i | 85.1 | 10.8 | n/i | n/i | n/i |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – |

## temporal-sf10 — custom/temporal

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt |
|---|---:|---:|---:|---:|---:|---:|
| a01 | n/i | 30.7 | 9.6 | n/i | n/i | n/i |
| a02 | n/i | 30.1 | 4.7 | n/i | n/i | n/i |
| a03 | n/i | 187.9 | 6.9 | n/i | n/i | n/i |
| a04 | n/i | 117.1 | 8.4 | n/i | n/i | n/i |
| a05 | n/i | 2.23s | 38.7 | n/i | n/i | n/i |
| a06 | n/i | 212.1 | 9.9 | n/i | n/i | n/i |
| a07 | n/i | 31.1 | 7.9 | n/i | n/i | n/i |
| a08 | n/i | 145.0 | 13.6 | n/i | n/i | n/i |
| a09 | n/i | 253.1 | 17.9 | n/i | n/i | n/i |
| a10 | n/i | 184.5 | 18.3 | n/i | n/i | n/i |
| a11 | n/i | 14.5 | 2.2 | n/i | n/i | n/i |
| a12 | n/i | 11.4 | 2.2 | n/i | n/i | n/i |
| a13 | n/i | 10.4 | 2.0 | n/i | n/i | n/i |
| a14 | n/i | 13.6 | 7.4 | n/i | n/i | n/i |
| a15 | n/i | 30.1 | 7.7 | n/i | n/i | n/i |
| b01 | n/i | 5.15s | 291.6 | n/i | n/i | n/i |
| b02 | n/i | 16.20s | 357.2 | n/i | n/i | n/i |
| c01 | n/i | 56.65s | 102.1 | n/i | n/i | n/i |
| c02 | n/i | 56.43s | 84.4 | n/i | n/i | n/i |
| c03 | n/i | 129.0 | 10.6 | n/i | n/i | n/i |
| c04 | n/i | 94.33s | 128.5 | n/i | n/i | n/i |
| c05 | n/i | 94.59s | 126.9 | n/i | n/i | n/i |
| c06 | n/i | 196.7 | 14.7 | n/i | n/i | n/i |
| c07 | n/i | 159.53s | 243.6 | n/i | n/i | n/i |
| c08 | n/i | 165.61s | 241.6 | n/i | n/i | n/i |
| c09 | n/i | 285.9 | 18.8 | n/i | n/i | n/i |
| a01_ctl | n/i | 333.7 | 21.5 | n/i | n/i | n/i |
| a02_ctl | n/i | 27.5 | 6.9 | n/i | n/i | n/i |
| a03_ctl | n/i | 322.8 | 6.8 | n/i | n/i | n/i |
| a04_ctl | n/i | 109.4 | 8.3 | n/i | n/i | n/i |
| a05_ctl | n/i | 26.7 | 6.9 | n/i | n/i | n/i |
| a06_ctl | n/i | 148.9 | 16.1 | n/i | n/i | n/i |
| a07_ctl | n/i | 403.0 | 22.1 | n/i | n/i | n/i |
| a08_ctl | n/i | 198.8 | 17.3 | n/i | n/i | n/i |
| a09_ctl | n/i | 117.6 | 13.0 | n/i | n/i | n/i |
| a10_ctl | n/i | 143.1 | 12.7 | n/i | n/i | n/i |
| a11_ctl | n/i | 287.6 | 2.8 | n/i | n/i | n/i |
| a12_ctl | n/i | 288.0 | 2.8 | n/i | n/i | n/i |
| a13_ctl | n/i | 288.1 | 2.8 | n/i | n/i | n/i |
| a14_ctl | n/i | 2.66s | 215.1 | n/i | n/i | n/i |
| a15_ctl | n/i | 299.8 | 9.3 | n/i | n/i | n/i |
| b01_ctl | n/i | 212.9 | 194.2 | n/i | n/i | n/i |
| b02_ctl | n/i | 4.66s | 1.16s | n/i | n/i | n/i |
| c01_ctl | n/i | 35.13s | 28.0 | n/i | n/i | n/i |
| c02_ctl | n/i | 34.88s | 26.6 | n/i | n/i | n/i |
| c03_ctl | n/i | 90.8 | 8.6 | n/i | n/i | n/i |
| c04_ctl | n/i | 52.47s | 65.0 | n/i | n/i | n/i |
| c05_ctl | n/i | 52.72s | 57.7 | n/i | n/i | n/i |
| c06_ctl | n/i | 126.9 | 14.6 | n/i | n/i | n/i |
| c07_ctl | n/i | 78.72s | 146.7 | n/i | n/i | n/i |
| c08_ctl | n/i | 78.38s | 123.7 | n/i | n/i | n/i |
| c09_ctl | n/i | 160.7 | 21.1 | n/i | n/i | n/i |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – |

