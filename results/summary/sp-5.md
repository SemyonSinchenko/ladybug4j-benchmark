# Run `sp-5`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1}, 'timeout_s': 120.0, 'measure_budget_s': 300.0, 'drop_caches': False}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — spill/agg

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| a1 | 1.16s | 3.07s | 379.8 | 3.94s | n/s |
| a2 | 1.30s | 5.08s | 988.8 | 9.13s | n/s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 0.31× (2) | 2.00× (2) | 0.20× (2) | – |

## snb-sf0.1 — spill/join

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| j1 | 4.67s | 1.43s | 516.5 | 2.45s | n/s |
| j2 | 2.01s | 533.9 | 1.26s | 1.04s | n/s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 3.50× (2) | 3.80× (2) | 1.91× (2) | – |

## snb-sf0.1 — spill/planner

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| pl1 | 1.64s | 176.5 | 39.8 | 2.46s | n/s |
| pl2 | 193.5 | 49.9 | 38.2 | 356.4 | n/s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 6.00× (2) | 14.44× (2) | 0.60× (2) | – |

## snb-sf0.1 — spill/sort

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| so1 | 3.34s | 2.95s | 1.08s | 1.50s | n/s |
| so2 | 1.42s | 1.02s | 1.17s | 610.7 | n/s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 1.25× (2) | 1.94× (2) | 2.27× (2) | – |

