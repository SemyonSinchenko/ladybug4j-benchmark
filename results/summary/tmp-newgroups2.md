# Run `tmp-newgroups2`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': False}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0', 'ladybug4j': '0.1.0 (2dc6e05, codegen interpreted)', 'ladybug4j-eager': '0.1.0 (2dc6e05, codegen eager)'}
- Git: {'sha': 'dd52bfe5cdcaa81144da8b76f56b2e055c5ff377', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/cycles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-eager |
|---|---:|---:|---:|---:|---:|---:|---:|
| c1 | 103.2 | 433.7 | 23.3 | 640.9 | 140.0 | 740.8 | 680.0 |
| c2 | 399.1 | 183.3 | 233.9 | 841.7 | 23.9 | 54.6 | 67.5 |
| c3 | 243.3 | 50.3 | 227.0 | 100.4 | 6.3 | 46.1 | 54.6 |
| c4 | 134.2 | 69.2 | 30.5 | 491.9 | 139.9 | 193.9 | 222.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 1.48× (4) | 2.44× (4) | 0.47× (4) | 4.62× (4) | 1.39× (4) | 1.25× (4) |

