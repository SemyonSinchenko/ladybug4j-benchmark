# Run `aws-ng-temporal`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {}
- Git: {'sha': '052c93f176420b2613ce62916f1d5edb156a075e', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## temporal-sf1 — custom/decimal

| query | neug |
|---|---:|
| dc1 | n/i |
| dc2 | n/i |
| dc3 | n/i |
| dc4 | n/i |
| dc5 | n/i |
| dc6 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – |

## temporal-sf1 — custom/temporal

| query | neug |
|---|---:|
| a01 | n/i |
| a02 | n/i |
| a03 | n/i |
| a04 | n/i |
| a05 | n/i |
| a06 | n/i |
| a07 | n/i |
| a08 | n/i |
| a09 | n/i |
| a10 | n/i |
| a11 | n/i |
| a12 | n/i |
| a13 | n/i |
| a14 | n/i |
| a15 | n/i |
| b01 | n/i |
| b02 | n/i |
| c01 | n/i |
| c02 | n/i |
| c03 | n/i |
| c04 | n/i |
| c05 | n/i |
| c06 | n/i |
| c07 | n/i |
| c08 | n/i |
| c09 | n/i |
| a01_ctl | n/i |
| a02_ctl | n/i |
| a03_ctl | n/i |
| a04_ctl | n/i |
| a05_ctl | n/i |
| a06_ctl | n/i |
| a07_ctl | n/i |
| a08_ctl | n/i |
| a09_ctl | n/i |
| a10_ctl | n/i |
| a11_ctl | n/i |
| a12_ctl | n/i |
| a13_ctl | n/i |
| a14_ctl | n/i |
| a15_ctl | n/i |
| b01_ctl | n/i |
| b02_ctl | n/i |
| c01_ctl | n/i |
| c02_ctl | n/i |
| c03_ctl | n/i |
| c04_ctl | n/i |
| c05_ctl | n/i |
| c06_ctl | n/i |
| c07_ctl | n/i |
| c08_ctl | n/i |
| c09_ctl | n/i |
| **speedup vs neo4j-community** (geomean, n) | – |

## temporal-sf10 — custom/decimal

| query | neug |
|---|---:|
| dc1 | n/i |
| dc2 | n/i |
| dc3 | n/i |
| dc4 | n/i |
| dc5 | n/i |
| dc6 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – |

## temporal-sf10 — custom/temporal

| query | neug |
|---|---:|
| a01 | n/i |
| a02 | n/i |
| a03 | n/i |
| a04 | n/i |
| a05 | n/i |
| a06 | n/i |
| a07 | n/i |
| a08 | n/i |
| a09 | n/i |
| a10 | n/i |
| a11 | n/i |
| a12 | n/i |
| a13 | n/i |
| a14 | n/i |
| a15 | n/i |
| b01 | n/i |
| b02 | n/i |
| c01 | n/i |
| c02 | n/i |
| c03 | n/i |
| c04 | n/i |
| c05 | n/i |
| c06 | n/i |
| c07 | n/i |
| c08 | n/i |
| c09 | n/i |
| a01_ctl | n/i |
| a02_ctl | n/i |
| a03_ctl | n/i |
| a04_ctl | n/i |
| a05_ctl | n/i |
| a06_ctl | n/i |
| a07_ctl | n/i |
| a08_ctl | n/i |
| a09_ctl | n/i |
| a10_ctl | n/i |
| a11_ctl | n/i |
| a12_ctl | n/i |
| a13_ctl | n/i |
| a14_ctl | n/i |
| a15_ctl | n/i |
| b01_ctl | n/i |
| b02_ctl | n/i |
| c01_ctl | n/i |
| c02_ctl | n/i |
| c03_ctl | n/i |
| c04_ctl | n/i |
| c05_ctl | n/i |
| c06_ctl | n/i |
| c07_ctl | n/i |
| c08_ctl | n/i |
| c09_ctl | n/i |
| **speedup vs neo4j-community** (geomean, n) | – |

