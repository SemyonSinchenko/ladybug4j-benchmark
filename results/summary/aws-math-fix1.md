# Run `aws-math-fix1`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## finbench-sf0.1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| m5 | 66.7 | 14.2 | 6.9 | 6.1 | 178.8 |
| m6 | n/i | 9.7 | 6.2 | n/i | n/i |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 4.71× (1) | 9.60× (1) | 10.87× (1) | 0.37× (1) |

## finbench-sf1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| m5 | 684.9 | 33.1 | 35.5 | 12.5 | 1.96s |
| m6 | n/i | 23.4 | 33.4 | n/i | n/i |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 20.68× (1) | 19.30× (1) | 54.68× (1) | 0.35× (1) |

