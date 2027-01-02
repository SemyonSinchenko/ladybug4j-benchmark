# Run `aws-l4j4-lsqb`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (92c580d, codegen adaptive)', 'ladybug4j-bolt': '0.1.0 (92c580d)'}
- Git: {'sha': '5d57f6eed42e1e8592c70f7461acc979a9eedecc', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## lsqb-sf0.1 — lsqb

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| q1 | 256.2 | 259.4 |
| q2 | 24.7 | 23.6 |
| q3 | 37.6 | 35.8 |
| q4 | 8.3 | 7.7 |
| q5 | 32.1 | 33.1 |
| q6 | 7.2 | 7.5 |
| q7 | 86.2 | 80.3 |
| q8 | 79.9 | 82.4 |
| q9 | 12.8 | 13.2 |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## lsqb-sf1 — lsqb

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| q1 | 8.19s | 8.21s |
| q2 | 154.7 | 163.6 |
| q3 | 330.3 | 326.4 |
| q4 | 50.8 | 48.2 |
| q5 | 354.9 | 357.0 |
| q6 | 59.5 | 56.2 |
| q7 | 969.0 | 992.9 |
| q8 | 1.04s | 1.06s |
| q9 | 27.2 | 26.5 |
| **speedup vs neo4j-community** (geomean, n) | – | – |

