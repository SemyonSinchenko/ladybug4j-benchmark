# Run `tmp-newgroups1`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': False}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0', 'ladybug4j': '0.1.0 (2dc6e05, codegen interpreted)', 'ladybug4j-eager': '0.1.0 (2dc6e05, codegen eager)'}
- Git: {'sha': 'dd52bfe5cdcaa81144da8b76f56b2e055c5ff377', 'dirty': False}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/cycles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-eager |
|---|---:|---:|---:|---:|---:|---:|---:|
| c1 | 1.29s | 452.3 | 63.1 | 1.47s | 61.3 | 628.6 | 691.0 |
| c2 | 3.17s | 433.6 | 56.5 | 2.82s | 13.7 | 255.4 | 282.6 |
| c3 | 945.1 | 350.1 | 4.80s | 161.8 | 5.5 | 313.3 | 314.5 |
| c4 | error | 694.6 ? | 129.2 ? | 2.56s ? | 107.3 ? | 1.48s ? | 1.53s ? |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (3) | 3.84× (3) | 6.10× (3) | 1.79× (3) | 94.32× (3) | 4.26× (3) | 3.98× (3) |

## snb-sf0.1 — custom/factorization

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-eager |
|---|---:|---:|---:|---:|---:|---:|---:|
| fz1 | 266.2 | 83.3 | 17.4 | 73.2 | 47.1 | 66.1 | 74.9 |
| fz2 | 232.3 | 57.8 | 115.7 | 42.4 | 4.03s | 139.3 | 81.5 |
| fz3 | 148.1 | 6.4 | 11.5 | 9.5 | 27.3 | 44.5 | 88.4 |
| fz4 | 286.6 | 213.8 | 13.3 | 59.9 | 56.2 | 231.2 | 127.7 |
| fz5 | 133.3 | 56.6 | 11.2 | 23.7 | 18.8 | 39.9 | 36.1 |
| fz6 | 113.3 | 13.9 | 18.6 | 23.4 | 18.3 | 21.2 | 45.1 |
| fz7 | 57.8 | 4.8 | 6.0 | 5.0 | 0.6 | 7.8 | 6.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 5.13× (7) | 9.30× (7) | 6.47× (7) | 4.57× (7) | 3.23× (7) | 3.16× (7) |

## snb-sf0.1 — custom/fanout

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-eager |
|---|---:|---:|---:|---:|---:|---:|---:|
| f1 | 83.0 | 34.1 | 15.6 | 16.0 | 30.6 | 55.5 | 68.7 |
| f2 | 79.7 | 12.3 | 10.5 | 18.2 | 13.0 | 14.7 | 17.2 |
| f3 | 41.6 | 8.7 | 16.7 | 8.7 | 14.3 | 13.6 | 14.1 |
| f4 | 14.5 | 8.9 | 10.8 | 5.2 | 5.3 | 84.4 | 89.4 |
| f5 | 10.4 | 4.4 | 5.4 | 3.5 | 3.5 | 7.0 | 8.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 3.10× (5) | 3.04× (5) | 3.90× (5) | 3.31× (5) | 1.45× (5) | 1.28× (5) |

## snb-sf0.1 — custom/frontier

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-eager |
|---|---:|---:|---:|---:|---:|---:|---:|
| fr1 | 4.6 | 1.8 | 4.5 | 2.7 | 0.4 | 4.0 | 4.4 |
| fr10 | 4.6 | 1.5 | 5.4 | 3.0 | 1.1 | 3.9 | 7.8 |
| fr100 | 18.9 | 5.4 | 6.0 | 6.4 | 7.4 | 9.4 | 11.0 |
| fr1000 | 102.3 | 42.1 | 11.8 | 35.1 | 55.3 | 36.3 | 44.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 2.89× (4) | 2.21× (4) | 2.17× (4) | 3.98× (4) | 1.66× (4) | 1.25× (4) |

## snb-sf0.1 — custom/triangles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-eager |
|---|---:|---:|---:|---:|---:|---:|---:|
| t1 | 320.4 | 28.9 | 12.7 | 48.9 | 3.5 | 40.0 | 88.4 |
| t2 | 632.3 | 74.9 | 39.6 | 123.1 | 6.7 | 48.9 | 62.3 |
| t3 | 172.1 | 108.2 | 17.7 | 55.2 | 9.0 | 101.9 | 177.1 |
| t4 | 587.4 | 12.3 | 49.3 | 35.3 | 2.5 | 12.3 | 22.4 |
| t5 | 1.45s | 60.3 | 39.0 | 24.0 | 52.0 | 155.5 | 186.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 11.12× (5) | 17.68× (5) | 10.10× (5) | 64.05× (5) | 9.50× (5) | 5.92× (5) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | neo4j-community | custom/cycles/c4 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.MemoryPoolOutOfMemoryErro |
