# Run `aws-l4j4-ts2`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (92c580d, codegen adaptive)', 'ladybug4j-bolt': '0.1.0 (92c580d)'}
- Git: {'sha': '5d57f6eed42e1e8592c70f7461acc979a9eedecc', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/datetime

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| ts2 | 38.0 ? | 17.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## snb-sf1 — custom/datetime

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| ts2 | 53.0 ? | 92.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – | – |

