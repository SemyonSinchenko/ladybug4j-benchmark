# Run `aws-probe-cyc`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 0}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0'}
- Git: {'sha': 'dd52bfe5cdcaa81144da8b76f56b2e055c5ff377', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf1 — custom/cycles

| query | neo4j-community |
|---|---:|
| c1 | 242.43s |
| c2 | 162.00s |
| c3 | 46.01s |
| c4 | timeout |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (3) |

## snb-sf1 — custom/factorization

| query | neo4j-community |
|---|---:|
| fz1 | 3.80s |
| fz2 | 4.41s |
| fz3 | 4.05s |
| fz4 | 5.67s |
| fz5 | 3.68s |
| fz6 | 3.18s |
| fz7 | 697.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) |

## snb-sf1 — custom/frontier

| query | neo4j-community |
|---|---:|
| fr1 | 3.3 |
| fr10 | 12.6 |
| fr100 | 89.7 |
| fr1000 | 892.1 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf1 | neo4j-community | custom/cycles/c4 | timeout |  |
