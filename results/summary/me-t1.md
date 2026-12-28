# Run `me-t1`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': False}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `n/i` = not implemented for that engine.

## snb-sf0.1 — _tmp

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| t1 | 52.2 | 1.3 | 0.7 | 2.8 | 14.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 41.20× (1) | 72.20× (1) | 18.37× (1) | 3.54× (1) |

