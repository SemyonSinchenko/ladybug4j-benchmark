# Run `aws-lc21-temporal`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'lance-csr': '0.21.0'}
- Git: {'sha': 'b56a06f755b86bb7c29af75de5b9e6054a0df2ff', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## temporal-sf1 — custom/temporal

| query | lance-csr |
|---|---:|
| a01 | 20.4 ? |
| a02 | 11.5 ? |
| a03 | 25.1 ? |
| a04 | 25.6 ? |
| a05 | 11.7 ? |
| a06 | 21.7 ? |
| a07 | 17.9 ? |
| a08 | 41.5 ? |
| a09 | 39.9 ? |
| a10 | 44.6 ? |
| a11 | 13.1 ? |
| a12 | 14.4 ? |
| a13 | 10.7 ? |
| a14 | 27.4 ? |
| a15 | 16.8 ? |
| b01 | 64.0 ? |
| b02 | 54.1 ? |
| c01 | 460.0 ? |
| c02 | 433.1 ? |
| c03 | 292.1 ? |
| c04 | 767.0 ? |
| c05 | 774.0 ? |
| c06 | 366.4 ? |
| c07 | 1.10s ? |
| c08 | 1.10s ? |
| c09 | 404.9 ? |
| a01_ctl | 45.9 ? |
| a02_ctl | 4.1 ? |
| a03_ctl | 15.3 ? |
| a04_ctl | 23.3 ? |
| a05_ctl | 4.6 ? |
| a06_ctl | 22.8 ? |
| a07_ctl | 44.6 ? |
| a08_ctl | 74.4 ? |
| a09_ctl | 22.0 ? |
| a10_ctl | 22.2 ? |
| a11_ctl | 15.1 ? |
| a12_ctl | 13.2 ? |
| a13_ctl | 14.2 ? |
| a14_ctl | 64.6 ? |
| a15_ctl | 14.2 ? |
| b01_ctl | 56.2 ? |
| b02_ctl | 215.5 ? |
| c01_ctl | 510.7 ? |
| c02_ctl | 487.8 ? |
| c03_ctl | 130.8 ? |
| c04_ctl | 1.44s ? |
| c05_ctl | 88.5 ? |
| c06_ctl | 39.2 ? |
| c07_ctl | 3.09s ? |
| c08_ctl | 1.11s ? |
| c09_ctl | 55.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## temporal-sf10 — custom/temporal

| query | lance-csr |
|---|---:|
| a01 | 239.4 ? |
| a02 | 68.2 ? |
| a03 | 197.8 ? |
| a04 | 198.8 ? |
| a05 | 115.2 ? |
| a06 | 162.4 ? |
| a07 | 241.1 ? |
| a08 | 382.0 ? |
| a09 | 326.7 ? |
| a10 | 383.4 ? |
| a11 | 224.8 ? |
| a12 | 104.1 ? |
| a13 | 78.1 ? |
| a14 | 247.7 ? |
| a15 | 266.8 ? |
| b01 | 764.8 ? |
| b02 | 907.6 ? |
| c01 | 9.19s ? |
| c02 | 9.25s ? |
| c03 | 1.15s ? |
| c04 | 17.62s ? |
| c05 | 17.59s ? |
| c06 | 1.64s ? |
| c07 | 24.49s ? |
| c08 | 24.55s ? |
| c09 | 1.64s ? |
| a01_ctl | 215.6 ? |
| a02_ctl | 33.0 ? |
| a03_ctl | 123.0 ? |
| a04_ctl | 183.1 ? |
| a05_ctl | 36.9 ? |
| a06_ctl | 167.6 ? |
| a07_ctl | 268.3 ? |
| a08_ctl | 678.7 ? |
| a09_ctl | 148.0 ? |
| a10_ctl | 151.6 ? |
| a11_ctl | 177.1 ? |
| a12_ctl | 178.3 ? |
| a13_ctl | 176.9 ? |
| a14_ctl | 712.3 ? |
| a15_ctl | 189.8 ? |
| b01_ctl | 665.5 ? |
| b02_ctl | 2.85s ? |
| c01_ctl | 12.02s ? |
| c02_ctl | 12.00s ? |
| c03_ctl | 658.9 ? |
| c04_ctl | 41.00s ? |
| c05_ctl | 703.1 ? |
| c06_ctl | 173.8 ? |
| c07_ctl | 111.41s ? |
| c08_ctl | 13.94s ? |
| c09_ctl | 316.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

