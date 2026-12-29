# Run `lc-temporal-dev1`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1}, 'timeout_s': 120.0, 'measure_budget_s': 300.0, 'drop_caches': False}
- Engine versions: {'ladybug': '0.24.1', 'lance-csr': '0.21.0'}
- Git: {'sha': 'b56a06f755b86bb7c29af75de5b9e6054a0df2ff', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## temporal-sf1 — custom/temporal

| query | ladybug | lance-csr |
|---|---:|---:|
| a01 | 16.4 | 27.6 |
| a02 | 16.1 | 16.9 |
| a03 | 127.7 | 59.9 |
| a04 | 64.6 | 35.5 |
| a05 | 1.30s | 27.4 |
| a06 | 89.9 | 58.8 |
| a07 | 13.8 | 25.8 |
| a08 | 67.3 | 46.8 |
| a09 | 105.7 | 46.9 |
| a10 | 92.7 | 57.2 |
| a11 | 8.0 | 24.3 |
| a12 | 5.5 | 21.8 |
| a13 | 5.4 | 17.0 |
| a14 | 6.4 | 38.5 |
| a15 | 17.4 | 25.5 |
| b01 | 3.21s | 210.3 |
| b02 | 7.32s | 250.6 |
| c01 | 5.08s | 1.16s |
| c02 | 5.03s | 1.20s |
| c03 | 84.3 | 299.1 |
| c04 | 9.21s | 2.08s |
| c05 | 9.31s | 2.27s |
| c06 | 136.2 | 379.4 |
| c07 | 18.56s | 2.84s |
| c08 | 18.23s | 2.80s |
| c09 | 247.3 | 364.0 |
| a01_ctl | 145.1 | 68.9 |
| a02_ctl | 12.5 | 11.7 |
| a03_ctl | 219.5 | 49.3 |
| a04_ctl | 55.8 | 37.4 |
| a05_ctl | 13.0 | 12.3 |
| a06_ctl | 92.9 | 89.7 |
| a07_ctl | 195.2 | 65.0 |
| a08_ctl | 95.4 | 81.8 |
| a09_ctl | 23.7 | 32.4 |
| a10_ctl | 36.3 | 31.3 |
| a11_ctl | 191.8 | 30.4 |
| a12_ctl | 191.9 | 36.0 |
| a13_ctl | 191.8 | 30.0 |
| a14_ctl | 1.73s | 227.8 |
| a15_ctl | 202.2 | 38.3 |
| b01_ctl | 113.7 | 192.2 |
| b02_ctl | 2.13s | 1.00s |
| c01_ctl | 2.59s | 1.19s |
| c02_ctl | 2.69s | 1.23s |
| c03_ctl | 37.4 | 118.9 |
| c04_ctl | 3.76s | 3.95s |
| c05_ctl | 3.73s | ~~3514.2~~ ✗ |
| c06_ctl | 52.2 | 207.2 |
| c07_ctl | 5.66s | 7.96s |
| c08_ctl | 5.71s | ~~7975.7~~ ✗ |
| c09_ctl | 96.1 | ~~324.3~~ ✗ |
| **speedup vs neo4j-community** (geomean, n) | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| temporal-sf1 | lance-csr | custom/temporal/c05_ctl | ok | mismatch vs ladybug: b0: row 0: (1994493,) vs (1994499,) |
| temporal-sf1 | lance-csr | custom/temporal/c08_ctl | ok | mismatch vs ladybug: b0: row 0: (5277073,) vs (5280266,) |
| temporal-sf1 | lance-csr | custom/temporal/c09_ctl | ok | mismatch vs ladybug: b0: row count 54474 vs 54477 |
