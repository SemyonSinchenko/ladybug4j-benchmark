# Run `aws-all5-spill`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-spill`, limits `{'name': 'spill', 'MemoryMax': '2G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'ladybug': '0.24.1', 'ladybug4j': '0.1.0 (86912b8, codegen interpreted)', 'ladybug4j-bolt': '0.1.0 (86912b8)', 'ladybug4j-eager': '0.1.0 (86912b8, codegen eager)', 'lance-csr': '0.21.0', 'neo4j-community': '2026.11.0', 'relate': None}
- Git: {'sha': 'b56a06f755b86bb7c29af75de5b9e6054a0df2ff', 'dirty': True}
- Merged from runs ['aws-lc21-spill', 'aws-all4-spill'] (same bindings; per dataset/engine source in run.json `owners`)

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — spill/agg

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| a1 | 1.61s | 3.38s | 199.2 | oom | n/s | 402.5 | 487.8 | 493.1 |
| a2 | 1.51s | 4.47s | 89.9 | 786.5 | n/s | 523.1 | 509.1 | 510.1 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 0.40× (2) | 11.65× (2) | 1.92× (1) | – | 3.40× (2) | 3.13× (2) | 3.11× (2) |

## snb-sf0.1 — spill/join

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| j1 | 5.72s | 399.7 | 113.8 | oom | n/s | 150.1 | 135.4 | 178.3 |
| j2 | 2.35s | 210.7 | 95.2 | oom | n/s | 135.7 | 130.8 | 137.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 12.64× (2) | 35.24× (2) | – | – | 25.71× (2) | 27.57× (2) | 23.43× (2) |

## snb-sf0.1 — spill/planner

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| pl1 | 2.19s | 348.3 | 5.9 | 419.9 | n/s | 98.9 | 98.3 | 121.9 |
| pl2 | 238.8 | 78.6 | 6.1 | 71.7 | n/s | 30.5 | 36.2 | 39.3 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 4.37× (2) | 119.54× (2) | 4.16× (2) | – | 13.15× (2) | 12.12× (2) | 10.44× (2) |

## snb-sf0.1 — spill/sort

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| so1 | 3.69s | 2.67s | 300.3 | 720.0 | n/s | 343.3 | 326.2 | 329.5 |
| so2 | 1.64s | 813.0 | 370.6 | 146.5 | n/s | 294.2 | 295.5 | 285.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 1.67× (2) | 7.37× (2) | 7.57× (2) | – | 7.73× (2) | 7.92× (2) | 8.02× (2) |

## snb-sf1 — spill/agg

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| a1 | 64.55s | error | 13.52s | oom | n/s | timeout | timeout | timeout |
| a2 | error | error | 90.92s ? | oom | n/s | timeout | timeout | timeout |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | – | 4.78× (1) | – | – | –* | –* | –* |

\* Counting timeouts as the time limit: ladybug4j 0.22× (1); ladybug4j-eager 0.22× (1); ladybug4j-bolt 0.22× (1).

## snb-sf1 — spill/join

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| j1 | timeout | error | 118.24s ? | oom | n/s | error | error | error |
| j2 | error | error | 134.62s ? | oom | n/s | error | error | oom |
| **speedup vs neo4j-community** (geomean, n) | – | – | –* | – | – | – | – | – |

\* Counting timeouts as the time limit: duckpgq 2.54× (1).

## snb-sf1 — spill/planner

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| pl1 | 74.55s | error | 13.2 | 7.93s | n/s | oom | oom | oom |
| pl2 | 7.97s | 379.3 | 42.2 | 1.44s | n/s | oom | oom | oom |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (2) | 21.01× (1) | 1033.21× (2) | 7.21× (2) | – | – | – | – |

## snb-sf1 — spill/sort

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| so1 | oom | error | 23.12s ? | oom | n/s | error | error | error |
| so2 | error | error | 27.52s ? | oom | n/s | error | error | error |
| **speedup vs neo4j-community** (geomean, n) | – | – | – | – | – | – | – | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | lance-csr | spill/agg/a1 | oom |  |
| snb-sf0.1 | lance-csr | spill/join/j1 | oom |  |
| snb-sf0.1 | lance-csr | spill/join/j2 | oom |  |
| snb-sf1 | lance-csr | spill/agg/a1 | oom |  |
| snb-sf1 | lance-csr | spill/agg/a2 | oom |  |
| snb-sf1 | lance-csr | spill/join/j1 | oom |  |
| snb-sf1 | lance-csr | spill/join/j2 | oom |  |
| snb-sf1 | lance-csr | spill/sort/so1 | oom |  |
| snb-sf1 | lance-csr | spill/sort/so2 | oom |  |
| snb-sf1 | ladybug4j | spill/agg/a1 | timeout |  |
| snb-sf1 | ladybug4j | spill/agg/a2 | timeout |  |
| snb-sf1 | ladybug4j | spill/join/j1 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 9 of pipeline 3 failed: java.lang.OutOfMemoryError: Java heap space |
| snb-sf1 | ladybug4j | spill/join/j2 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 2 of pipeline 1 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: page cache of 3 |
| snb-sf1 | ladybug4j | spill/planner/pl1 | oom |  |
| snb-sf1 | ladybug4j | spill/planner/pl2 | oom |  |
| snb-sf1 | ladybug4j | spill/sort/so1 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 13 of pipeline 2 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: memory limit d |
| snb-sf1 | ladybug4j | spill/sort/so2 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 14 of pipeline 2 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: memory limit d |
| snb-sf1 | ladybug4j-eager | spill/agg/a1 | timeout |  |
| snb-sf1 | ladybug4j-eager | spill/agg/a2 | timeout |  |
| snb-sf1 | ladybug4j-eager | spill/join/j1 | error | Ladybug4jError: LBJ-processor-execution-failed: LBJ-processor-execution-failed: operator 9 of pipeline 3 failed: java.lang.OutOfMemoryError: Java heap space |
| snb-sf1 | ladybug4j-eager | spill/join/j2 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 2 of pipeline 1 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: page cache of 4 |
| snb-sf1 | ladybug4j-eager | spill/planner/pl1 | oom |  |
| snb-sf1 | ladybug4j-eager | spill/planner/pl2 | oom |  |
| snb-sf1 | ladybug4j-eager | spill/sort/so1 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 13 of pipeline 2 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: memory limit d |
| snb-sf1 | ladybug4j-eager | spill/sort/so2 | error | Ladybug4jError: LBJ-processor-memory-limit: LBJ-processor-memory-limit: operator 14 of pipeline 2 failed: io.github.semyonsinchenko.ladybug4j.common.memory.MemoryLimitExceededException: memory limit d |
| snb-sf1 | ladybug4j-bolt | spill/agg/a1 | timeout |  |
| snb-sf1 | ladybug4j-bolt | spill/agg/a2 | timeout |  |
| snb-sf1 | ladybug4j-bolt | spill/join/j1 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.TransactionMemoryLimit" } |
| snb-sf1 | ladybug4j-bolt | spill/join/j2 | oom | BoltError: an IO error occurred: unexpected end of file |
| snb-sf1 | ladybug4j-bolt | spill/planner/pl1 | oom | BoltError: an IO error occurred: unexpected end of file |
| snb-sf1 | ladybug4j-bolt | spill/planner/pl2 | oom | BoltError: an IO error occurred: unexpected end of file |
| snb-sf1 | ladybug4j-bolt | spill/sort/so1 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.TransactionMemoryLimit" } |
| snb-sf1 | ladybug4j-bolt | spill/sort/so2 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "LBJ-processor-memory-limit: operator 14 of pipeli |
| snb-sf1 | neo4j-community | spill/agg/a2 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.MemoryPoolOutOfMemoryErro |
| snb-sf1 | neo4j-community | spill/join/j1 | timeout |  |
| snb-sf1 | neo4j-community | spill/join/j2 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "The allocation of an extra 2.0 MiB would use more |
| snb-sf1 | neo4j-community | spill/sort/so1 | oom | BoltError: unexpected response for PULL: Err(IOError { detail: Kind(UnexpectedEof) }) |
| snb-sf1 | neo4j-community | spill/sort/so2 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.TransientError.General.MemoryPoolOutOfMemoryErro |
| snb-sf1 | ladybug | spill/agg/a1 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/agg/a2 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/join/j1 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/join/j2 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/planner/pl1 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/sort/so1 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
| snb-sf1 | ladybug | spill/sort/so2 | error | RuntimeError: Buffer manager exception: Unable to allocate memory! The buffer pool is full and no memory could be freed! |
