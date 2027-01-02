# Run `aws-l4j5-lsqb`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (53a9826, codegen adaptive)', 'ladybug4j-bolt': '0.1.0 (53a9826)'}
- Git: {'sha': '5d57f6eed42e1e8592c70f7461acc979a9eedecc', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## lsqb-sf0.1 — lsqb

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| q1 | 262.2 | 267.8 |
| q2 | 21.6 | 21.9 |
| q3 | 37.4 | 35.6 |
| q4 | 7.9 | 7.6 |
| q5 | 33.7 | 32.1 |
| q6 | 8.7 | 7.4 |
| q7 | 74.6 | 78.9 |
| q8 | 74.9 | 81.5 |
| q9 | 12.8 | 13.0 |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## lsqb-sf1 — lsqb

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| q1 | 8.13s | 8.06s |
| q2 | 152.8 | 154.4 |
| q3 | 321.0 | 313.3 |
| q4 | 49.0 | 51.4 |
| q5 | 340.6 | 348.4 |
| q6 | 53.5 | 53.6 |
| q7 | 943.3 | 951.2 |
| q8 | 1.01s | 1.03s |
| q9 | 27.1 | 26.9 |
| **speedup vs neo4j-community** (geomean, n) | – | – |

