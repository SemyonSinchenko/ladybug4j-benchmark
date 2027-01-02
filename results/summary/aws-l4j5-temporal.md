# Run `aws-l4j5-temporal`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (53a9826, codegen adaptive)', 'ladybug4j-bolt': '0.1.0 (53a9826)'}
- Git: {'sha': '5d57f6eed42e1e8592c70f7461acc979a9eedecc', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## temporal-sf1 — custom/temporal

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| a01 | 8.9 ? | 11.6 ? |
| a02 | 7.0 ? | 9.6 ? |
| a03 | 16.1 ? | 16.3 ? |
| a04 | 11.8 ? | 10.4 ? |
| a05 | 5.7 ? | 5.9 ? |
| a06 | 13.0 ? | 11.7 ? |
| a07 | 4.1 ? | 5.8 ? |
| a08 | 11.5 ? | 18.6 ? |
| a09 | 15.7 ? | 45.9 ? |
| a10 | 18.2 ? | 29.9 ? |
| a11 | 2.2 ? | 2.3 ? |
| a12 | 1.7 ? | 1.8 ? |
| a13 | 1.8 ? | 1.5 ? |
| a14 | 4.6 ? | 4.3 ? |
| a15 | 2.8 ? | 2.8 ? |
| b01 | 14.9 ? | 12.8 ? |
| b02 | 299.2 ? | 299.4 ? |
| c01 | 149.5 ? | 150.2 ? |
| c02 | 147.9 ? | 147.2 ? |
| c03 | 6.1 ? | 5.9 ? |
| c04 | 149.2 ? | 149.4 ? |
| c05 | 149.6 ? | 150.2 ? |
| c06 | 4.5 ? | 5.5 ? |
| c07 | 150.5 ? | 150.8 ? |
| c08 | 150.6 ? | 149.8 ? |
| c09 | 4.7 ? | 5.6 ? |
| a01_ctl | 25.4 ? | 62.7 ? |
| a02_ctl | 7.8 ? | 8.6 ? |
| a03_ctl | 15.0 ? | 14.3 ? |
| a04_ctl | 7.4 ? | 9.2 ? |
| a05_ctl | 7.2 ? | 7.4 ? |
| a06_ctl | 18.9 ? | 19.7 ? |
| a07_ctl | 21.5 ? | 66.1 ? |
| a08_ctl | 24.9 ? | 45.3 ? |
| a09_ctl | 13.6 ? | 44.0 ? |
| a10_ctl | 14.7 ? | 54.7 ? |
| a11_ctl | 4.2 ? | 3.6 ? |
| a12_ctl | 3.7 ? | 3.5 ? |
| a13_ctl | 3.9 ? | 3.9 ? |
| a14_ctl | 29.0 ? | 26.3 ? |
| a15_ctl | 11.2 ? | 10.6 ? |
| b01_ctl | 20.4 ? | 22.7 ? |
| b02_ctl | 450.1 ? | 442.2 ? |
| c01_ctl | 10.1 ? | 10.0 ? |
| c02_ctl | 5.2 ? | 5.2 ? |
| c03_ctl | 10.8 ? | 12.4 ? |
| c04_ctl | 148.2 ? | 173.5 ? |
| c05_ctl | 121.4 ? | 160.1 ? |
| c06_ctl | 20.2 ? | 33.1 ? |
| c07_ctl | 537.9 ? | 576.8 ? |
| c08_ctl | 499.4 ? | 565.9 ? |
| c09_ctl | 37.2 ? | 64.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## temporal-sf10 — custom/temporal

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| a01 | 22.6 ? | 34.3 ? |
| a02 | 20.8 ? | 21.9 ? |
| a03 | 75.2 ? | 74.9 ? |
| a04 | 39.8 ? | 47.0 ? |
| a05 | 28.2 ? | 29.1 ? |
| a06 | 64.5 ? | 68.9 ? |
| a07 | 14.8 ? | 27.6 ? |
| a08 | 62.4 ? | 124.8 ? |
| a09 | 143.7 ? | 409.7 ? |
| a10 | 75.9 ? | 170.0 ? |
| a11 | 9.4 ? | 9.2 ? |
| a12 | 6.4 ? | 7.4 ? |
| a13 | 5.5 ? | 6.0 ? |
| a14 | 8.0 ? | 9.2 ? |
| a15 | 11.5 ? | 12.2 ? |
| b01 | 102.1 ? | 101.8 ? |
| b02 | 2.84s ? | 3.00s ? |
| c01 | 2.41s ? | 2.37s ? |
| c02 | 2.37s ? | 2.32s ? |
| c03 | 18.2 ? | 21.1 ? |
| c04 | 2.39s ? | 2.37s ? |
| c05 | 2.49s ? | 2.40s ? |
| c06 | 16.9 ? | 16.8 ? |
| c07 | 2.44s ? | 2.33s ? |
| c08 | 2.47s ? | 2.41s ? |
| c09 | 16.7 ? | 17.0 ? |
| a01_ctl | 182.8 ? | 497.9 ? |
| a02_ctl | 43.9 ? | 44.1 ? |
| a03_ctl | 96.3 ? | 96.5 ? |
| a04_ctl | 36.5 ? | 43.8 ? |
| a05_ctl | 46.6 ? | 44.0 ? |
| a06_ctl | 136.2 ? | 140.3 ? |
| a07_ctl | 178.0 ? | 499.2 ? |
| a08_ctl | 155.1 ? | 326.0 ? |
| a09_ctl | 127.9 ? | 383.3 ? |
| a10_ctl | 131.5 ? | 409.8 ? |
| a11_ctl | 24.2 ? | 26.6 ? |
| a12_ctl | 23.1 ? | 25.0 ? |
| a13_ctl | 24.0 ? | 25.1 ? |
| a14_ctl | 225.3 ? | 219.5 ? |
| a15_ctl | 64.9 ? | 64.8 ? |
| b01_ctl | 180.8 ? | 168.6 ? |
| b02_ctl | 4.45s ? | 4.58s ? |
| c01_ctl | 63.1 ? | 59.9 ? |
| c02_ctl | 32.8 ? | 32.5 ? |
| c03_ctl | 15.7 ? | 23.1 ? |
| c04_ctl | 2.76s ? | 2.77s ? |
| c05_ctl | 2.72s ? | 2.74s ? |
| c06_ctl | 32.0 ? | 46.7 ? |
| c07_ctl | 5.68s ? | 5.71s ? |
| c08_ctl | 5.63s ? | 5.68s ? |
| c09_ctl | 50.8 ? | 100.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

