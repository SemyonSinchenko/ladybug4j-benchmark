# Run `aws-cx1`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0', 'relate-bolt': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt |
|---|---:|---:|---:|---:|---:|---:|
| b6 | 45.3 | 1.9 | 5.1 | 16.2 | 12.1 | 13.5 |
| b7 | 210.9 | 22.4 | 18.5 | 18.6 | 962.7 | 948.1 |
| b8 | 529.5 | 25.1 | 29.2 | 12.7 | 1.51s | 1.50s |
| b9 | 364.5 | 28.3 | 27.0 | 16.6 | 511.3 | 523.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 15.64× (4) | 12.57× (4) | 13.05× (4) | 0.67× (4) | 0.65× (4) |

## snb-sf0.1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt |
|---|---:|---:|---:|---:|---:|---:|
| m7 | 85.8 | 14.1 | 9.9 | 2.5 | 120.1 | 150.3 |
| m8 | 115.9 | 15.6 | 12.5 | 3.8 | 426.9 | 436.0 |
| m9 | 202.0 | 20.0 | 30.0 | 6.0 | 687.7 | 697.7 |
| m10 | n/i | 21.2 | 14.7 | n/i | n/i | n/i |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (3) | 7.70× (3) | 8.13× (3) | 32.79× (3) | 0.38× (3) | 0.35× (3) |

## finbench-sf0.1 — custom/timepaths

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt |
|---|---:|---:|---:|---:|---:|---:|
| tp1 | 299.0 | 9.5 | 8.1 | ~~8.5~~ ✗ | 270.3 | 261.2 |
| tp2 | 548.5 | 20.9 | 10.1 | ~~12.7~~ ✗ | 616.0 | 596.7 |
| tp3 | 215.5 | 10.4 | 8.0 | 8.6 | 186.9 | 181.8 |
| tp4 | n/i | 11.9 | 13.3 | n/i | n/i | n/i |
| tp5 | 114.3 | 20.9 | 9.0 | 8.8 | 182.2 | 181.3 |
| tp6 | 195.3 | 26.9 | 10.7 | 12.6 | 16.4 | 16.8 |
| tp7 | 162.3 | 6.2 | 6.7 | 7.2 | 113.6 | 111.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 16.16× (6) | 25.89× (6) | 18.29× (4) | 1.52× (6) | 1.54× (6) |

## snb-sf1 — custom/boolean

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt |
|---|---:|---:|---:|---:|---:|---:|
| b6 | 418.8 | 46.6 | 18.6 | 106.0 | 46.4 | 62.9 |
| b7 | 2.50s | 171.2 | 26.7 | 80.6 | 11.43s | 11.00s |
| b8 | 5.49s | 173.9 | 31.7 | 30.7 | 17.39s | 16.95s |
| b9 | 3.97s | 192.9 | 31.7 | 37.6 | 3.84s | 4.03s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 17.09× (4) | 82.24× (4) | 39.02× (4) | 0.90× (4) | 0.83× (4) |

## snb-sf1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt |
|---|---:|---:|---:|---:|---:|---:|
| m7 | 953.6 | 128.2 | 22.0 | 11.0 | 3.54s | 3.51s |
| m8 | 1.24s | 129.3 | 24.7 | 13.2 | 6.16s | 6.15s |
| m9 | 2.15s | 145.0 | 35.5 | 16.1 | 9.30s | 9.15s |
| m10 | n/i | 187.3 | 21.9 | n/i | n/i | n/i |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (3) | 10.21× (3) | 51.01× (3) | 102.82× (3) | 0.23× (3) | 0.23× (3) |

## finbench-sf1 — custom/timepaths

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt |
|---|---:|---:|---:|---:|---:|---:|
| tp1 | 2.70s | 17.4 | 40.6 | ~~24.5~~ ✗ | 3.05s | 3.01s |
| tp2 | 4.76s | 36.1 | 65.7 | ~~45.0~~ ✗ | 7.00s | 6.90s |
| tp3 | 1.95s | 18.6 | 44.9 | ~~18.3~~ ✗ | 2.01s | 1.99s |
| tp4 | n/i | 21.3 | 94.7 | n/i | n/i | n/i |
| tp5 | 1.08s | 26.6 | 35.3 | 25.7 | 1.91s | 1.91s |
| tp6 | 1.66s | 40.3 | 49.5 | 30.2 | 278.5 | 268.7 |
| tp7 | 1.28s | 14.8 | 28.0 | 16.2 | 1.25s | 1.24s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 82.40× (6) | 46.33× (6) | 56.85× (3) | 1.13× (6) | 1.14× (6) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| finbench-sf0.1 | lance-csr | custom/timepaths/tp1 | ok | mismatch vs neo4j-community: b0: row 0: (220622750000.0, 43764) vs (220645695000.0, 43768) |
| finbench-sf0.1 | lance-csr | custom/timepaths/tp2 | ok | mismatch vs neo4j-community: b0: row 0: (303967542000.0, 60909) vs (304043641000.0, 60924) |
| finbench-sf1 | lance-csr | custom/timepaths/tp1 | ok | mismatch vs neo4j-community: b0: row 0: (2183745010000.0, 435980) vs (2183841530000.0, 435997) |
| finbench-sf1 | lance-csr | custom/timepaths/tp2 | ok | mismatch vs neo4j-community: b0: row 0: (2844260730000.0, 570025) vs (2844576730000.0, 570436) |
| finbench-sf1 | lance-csr | custom/timepaths/tp3 | ok | mismatch vs neo4j-community: b0: row 0: (26504, 0.995563423, 83288436600.0) vs (26505, 0.995563423, 83290292000.0) |
