# Run `aws-l4j4-temporal`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (92c580d, codegen adaptive)', 'ladybug4j-bolt': '0.1.0 (92c580d)'}
- Git: {'sha': '5d57f6eed42e1e8592c70f7461acc979a9eedecc', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## temporal-sf1 — custom/temporal

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| a01 | 9.4 ? | 19.1 ? |
| a02 | 9.9 ? | 8.8 ? |
| a03 | 15.0 ? | 17.2 ? |
| a04 | 8.3 ? | 9.0 ? |
| a05 | 6.5 ? | 6.1 ? |
| a06 | 15.5 ? | 11.5 ? |
| a07 | 19.3 ? | 6.9 ? |
| a08 | 11.2 ? | 19.6 ? |
| a09 | 15.4 ? | 46.2 ? |
| a10 | 15.3 ? | 29.2 ? |
| a11 | 2.2 ? | 2.2 ? |
| a12 | 1.8 ? | 1.5 ? |
| a13 | 1.4 ? | 1.7 ? |
| a14 | 4.6 ? | 4.2 ? |
| a15 | 3.0 ? | 2.7 ? |
| b01 | 14.8 ? | 12.8 ? |
| b02 | 269.5 ? | 301.4 ? |
| c01 | 150.3 ? | 153.6 ? |
| c02 | 147.4 ? | 149.5 ? |
| c03 | 6.1 ? | 5.8 ? |
| c04 | 149.9 ? | 152.3 ? |
| c05 | 150.6 ? | 152.0 ? |
| c06 | 5.4 ? | 5.3 ? |
| c07 | 150.6 ? | 150.9 ? |
| c08 | 151.3 ? | 153.2 ? |
| c09 | 4.7 ? | 5.5 ? |
| a01_ctl | 23.5 ? | 65.9 ? |
| a02_ctl | 8.9 ? | 8.5 ? |
| a03_ctl | 14.5 ? | 14.2 ? |
| a04_ctl | 7.3 ? | 8.4 ? |
| a05_ctl | 9.2 ? | 7.0 ? |
| a06_ctl | 19.7 ? | 22.8 ? |
| a07_ctl | 21.6 ? | 61.3 ? |
| a08_ctl | 24.5 ? | 45.1 ? |
| a09_ctl | 13.5 ? | 44.2 ? |
| a10_ctl | 13.9 ? | 44.9 ? |
| a11_ctl | 3.6 ? | 3.7 ? |
| a12_ctl | 3.5 ? | 3.4 ? |
| a13_ctl | 3.8 ? | 4.0 ? |
| a14_ctl | 27.7 ? | 27.3 ? |
| a15_ctl | 10.3 ? | 10.7 ? |
| b01_ctl | 21.1 ? | 23.4 ? |
| b02_ctl | 441.3 ? | 446.5 ? |
| c01_ctl | 9.1 ? | 10.2 ? |
| c02_ctl | 4.4 ? | 5.2 ? |
| c03_ctl | 13.3 ? | 12.7 ? |
| c04_ctl | 169.0 ? | 167.1 ? |
| c05_ctl | 158.8 ? | 155.1 ? |
| c06_ctl | 21.8 ? | 33.2 ? |
| c07_ctl | 578.6 ? | 575.3 ? |
| c08_ctl | 554.6 ? | 538.9 ? |
| c09_ctl | 39.1 ? | 63.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## temporal-sf10 — custom/temporal

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| a01 | 21.6 ? | 34.7 ? |
| a02 | 20.2 ? | 20.7 ? |
| a03 | 76.9 ? | 71.9 ? |
| a04 | 38.2 ? | 45.7 ? |
| a05 | 32.1 ? | 29.5 ? |
| a06 | 67.2 ? | 69.6 ? |
| a07 | 15.5 ? | 28.4 ? |
| a08 | 59.6 ? | 126.9 ? |
| a09 | 141.6 ? | 385.5 ? |
| a10 | 77.0 ? | 179.7 ? |
| a11 | 8.8 ? | 8.7 ? |
| a12 | 6.1 ? | 7.9 ? |
| a13 | 5.0 ? | 5.5 ? |
| a14 | 8.3 ? | 8.1 ? |
| a15 | 12.8 ? | 12.1 ? |
| b01 | 95.1 ? | 96.3 ? |
| b02 | 2.98s ? | 2.98s ? |
| c01 | 2.37s ? | 2.45s ? |
| c02 | 2.37s ? | 2.39s ? |
| c03 | 19.8 ? | 22.2 ? |
| c04 | 2.41s ? | 2.43s ? |
| c05 | 2.44s ? | 2.50s ? |
| c06 | 17.9 ? | 18.4 ? |
| c07 | 2.37s ? | 2.41s ? |
| c08 | 2.45s ? | 2.52s ? |
| c09 | 17.8 ? | 17.9 ? |
| a01_ctl | 179.2 ? | 501.1 ? |
| a02_ctl | 43.1 ? | 44.0 ? |
| a03_ctl | 100.7 ? | 91.2 ? |
| a04_ctl | 35.0 ? | 44.0 ? |
| a05_ctl | 43.8 ? | 44.4 ? |
| a06_ctl | 127.9 ? | 137.7 ? |
| a07_ctl | 182.0 ? | 502.1 ? |
| a08_ctl | 152.0 ? | 335.6 ? |
| a09_ctl | 128.2 ? | 361.4 ? |
| a10_ctl | 131.9 ? | 389.2 ? |
| a11_ctl | 23.2 ? | 27.5 ? |
| a12_ctl | 22.6 ? | 24.6 ? |
| a13_ctl | 23.5 ? | 24.5 ? |
| a14_ctl | 215.1 ? | 217.9 ? |
| a15_ctl | 62.6 ? | 64.3 ? |
| b01_ctl | 184.7 ? | 174.2 ? |
| b02_ctl | 4.55s ? | 4.67s ? |
| c01_ctl | 60.4 ? | 62.7 ? |
| c02_ctl | 33.5 ? | 34.6 ? |
| c03_ctl | 16.5 ? | 23.1 ? |
| c04_ctl | 2.85s ? | 2.79s ? |
| c05_ctl | 2.77s ? | 2.80s ? |
| c06_ctl | 32.3 ? | 56.2 ? |
| c07_ctl | 5.81s ? | 5.84s ? |
| c08_ctl | 5.71s ? | 5.69s ? |
| c09_ctl | 53.5 ? | 95.0 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

