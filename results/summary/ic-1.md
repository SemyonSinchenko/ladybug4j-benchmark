# Run `ic-1`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1}, 'timeout_s': 120.0, 'measure_budget_s': 300.0, 'drop_caches': False}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `n/i` = not implemented for that engine.

## snb-sf0.1 — snb-interactive

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| ic1 | 35.8 | 15.6 | 27.1 | 68.7 | 5.2 |
| ic2 | 60.3 | 13.4 | 50.3 | 26.4 | 80.7 |
| ic3 | 203.6 | 73.5 | 90.0 | 100.8 | 508.4 |
| ic4 | 52.2 | 14.3 | 27.4 | 48.5 | 115.8 |
| ic5 | 516.4 | 332.7 | 40.9 | 111.2 | 1.18s |
| ic6 | 153.4 | 31.1 | 13.8 | 28.0 | 546.0 |
| ic7 | 21.5 | 47.4 | 58.9 | 58.8 | 9.9 |
| ic8 | 8.4 | 4.7 | 22.7 | 13.4 | 4.5 |
| ic9 | 151.3 | 95.6 | 58.7 | 46.9 | 328.1 |
| is1 | 2.7 | 1.5 | 3.3 | 2.8 | 0.2 |
| is2 | 4.0 | 59.8 | 46.6 | 38.4 | 2.9 |
| is3 | 6.3 | 2.1 | 4.4 | 4.7 | 2.0 |
| is4 | 2.9 | 13.5 | 4.5 | 5.7 | 0.1 |
| is5 | 2.9 | 2.4 | 3.3 | 8.8 | 0.1 |
| is6 | 2.5 | 29.4 | 13.8 | 10.6 | 0.3 |
| is7 | 3.9 | 3.7 | 17.5 | 11.3 | 2.8 |
| ic10 | 81.7 | 56.2 | 20.5 | 76.2 | 223.4 |
| ic11 | 25.6 | 5.9 | 11.3 | 25.5 | 43.1 |
| ic12 | 236.2 | 103.4 | 41.4 | 2.06s | 443.7 |
| ic13 | 5.8 | 2.5 | 24.4 | 4.1 | 0.3 |
| ic14 | 101.0 | 37.1 | 395.2 | 129.8 | 196.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (21) | 1.37× (21) | 1.04× (21) | 0.81× (21) | 1.77× (21) |

