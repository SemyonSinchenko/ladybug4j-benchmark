# Run `aws-spill-try1`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-spill`, limits `{'name': 'spill', 'MemoryMax': '2G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — spill/agg

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| a1 | 1.42s | 3.38s | 199.2 | 617.6 | n/s |
| a2 | 1.52s | 4.47s | 89.9 | oom | n/s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 0.38× (2) | 11.00× (2) | 2.30× (1) | – |

## snb-sf0.1 — spill/join

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| j1 | 5.79s | 399.7 | 113.8 | oom | n/s |
| j2 | 2.31s | 210.7 | 95.2 | oom | n/s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 12.61× (2) | 35.13× (2) | – | – |

## snb-sf0.1 — spill/planner

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| pl1 | 2.20s | 348.3 | 5.9 | 415.0 | n/s |
| pl2 | 243.9 | 78.6 | 6.1 | 69.9 | n/s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 4.43× (2) | 121.31× (2) | 4.30× (2) | – |

## snb-sf0.1 — spill/sort

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| so1 | 3.71s | 2.67s | 300.3 | 705.3 | n/s |
| so2 | 1.65s | 813.0 | 370.6 | 146.7 | n/s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 1.68× (2) | 7.41× (2) | 7.68× (2) | – |

## snb-sf1 — spill/agg

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| a1 | 65.14s | error | 13.52s | oom | n/s |
| a2 | error | error | 90.92s ? | oom | n/s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | – | 4.82× (1) | – | – |

## snb-sf1 — spill/join

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| j1 | error | error | 118.24s ? | oom | n/s |
| j2 | error | error | 134.62s ? | oom | n/s |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – |

## snb-sf1 — spill/planner

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| pl1 | error | error | 13.2 ? | 7.84s ? | n/s |
| pl2 | error | 379.3 ? | 42.2 ? | 1.42s ? | n/s |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – |

## snb-sf1 — spill/sort

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| so1 | error | error | 23.12s ? | oom | n/s |
| so2 | error | error | 27.52s ? | oom | n/s |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | lance-csr | spill/agg/a2 | oom |  |
| snb-sf0.1 | lance-csr | spill/join/j1 | oom |  |
| snb-sf0.1 | lance-csr | spill/join/j2 | oom |  |
| snb-sf1 | neo4j-community | spill/agg/a2 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "The allocation of an extra 2.0 MiB would use more |
| snb-sf1 | neo4j-community | spill/join/j1 | error | BoltError: unexpected response for PULL: Err(IOError { detail: Kind(UnexpectedEof) }) |
| snb-sf1 | neo4j-community | spill/join/j2 | error | BoltError: an IO error occurred: Connection refused (os error 111) |
| snb-sf1 | neo4j-community | spill/planner/pl1 | error | BoltError: an IO error occurred: Connection refused (os error 111) |
| snb-sf1 | neo4j-community | spill/planner/pl2 | error | BoltError: an IO error occurred: Connection refused (os error 111) |
| snb-sf1 | neo4j-community | spill/sort/so1 | error | BoltError: an IO error occurred: Connection refused (os error 111) |
| snb-sf1 | neo4j-community | spill/sort/so2 | error | BoltError: an IO error occurred: Connection refused (os error 111) |
| snb-sf1 | ladybug | spill/agg/a1 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/agg/a2 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/join/j1 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/join/j2 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/planner/pl1 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/sort/so1 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/sort/so2 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | lance-csr | spill/agg/a1 | oom |  |
| snb-sf1 | lance-csr | spill/agg/a2 | oom |  |
| snb-sf1 | lance-csr | spill/join/j1 | oom |  |
| snb-sf1 | lance-csr | spill/join/j2 | oom |  |
| snb-sf1 | lance-csr | spill/sort/so1 | oom |  |
| snb-sf1 | lance-csr | spill/sort/so2 | oom |  |
