# Run `fb-1`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1}, 'timeout_s': 120.0, 'measure_budget_s': 300.0, 'drop_caches': False}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `n/i` = not implemented for that engine.

## finbench-sf0.1 — finbench

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| tcr1 | 33.8 | 7.4 | 8.4 | 77.4 | 3.6 |
| tcr2 | 31.6 | 7.3 | 10.6 | 82.2 | 1.10s |
| tcr3 | 18.1 | ~~6.0~~ ✗ | ~~9.7~~ ✗ | error | ~~0.5~~ ✗ |
| tcr4 | 25.2 | 4.5 | 10.4 | 57.2 | 0.7 |
| tcr5 | 27.9 | 8.8 | 9.1 | 87.2 | 4.8 |
| tcr6 | 70.4 | 2.0 | 11.9 | 20.2 | 1.1 |
| tcr7 | 21.8 | 4.9 | 10.1 | 46.1 | 0.8 |
| tcr8 | 6.5 | 7.2 | 16.3 | 50.8 | 2.8 |
| tcr9 | 14.1 | 8.9 | 10.9 | 72.8 | 1.1 |
| tsr1 | 8.9 | 1.4 | 2.7 | 6.7 | 0.2 |
| tsr2 | 25.5 | 4.5 | 9.6 | 47.0 | 2.1 |
| tsr3 | 21.5 | 2.8 | 5.1 | 39.9 | 2.3 |
| tsr4 | 26.9 | 2.0 | 3.3 | 15.2 | 1.4 |
| tsr5 | 12.7 | 1.4 | 5.3 | 13.5 | 1.3 |
| tsr6 | 7.2 | 1.0 | 11.1 | 13.3 | 1.7 |
| tcr10 | 94.0 | 6.0 | 13.1 | 107.2 | 2.0 |
| tcr11 | 31.3 | 6.3 | 9.5 | 18.3 | 1.7 |
| tcr12 | 63.3 | 1.6 | 10.8 | 9.9 | 0.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (18) | 6.44× (17) | 2.79× (17) | 0.71× (17) | 11.35× (17) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| finbench-sf0.1 | ladybug | finbench/tcr3 | ok | mismatch vs neo4j-community: b0: row 0: (-1,) vs (255,) |
| finbench-sf0.1 | duckpgq | finbench/tcr3 | ok | mismatch vs neo4j-community: b0: row 0: (-1,) vs (255,) |
| finbench-sf0.1 | lance-csr | finbench/tcr3 | error | NotImplementedError: Unsupported Cypher feature: OPTIONAL MATCH as the first clause |
| finbench-sf0.1 | relate | finbench/tcr3 | ok | mismatch vs neo4j-community: b0: row 0: (-1,) vs (255,) |
