# Run `l4j-dev1`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'ladybug4j': '0.1.0 (7ec36e8)', 'ladybug4j-bolt': '0.1.0 (7ec36e8)'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## lsqb-sf0.1 — lsqb

| query | ladybug4j | ladybug4j-bolt |
|---|---:|---:|
| q1 | 1.18s | 1.07s |
| q2 | 77.4 | 77.2 |
| q3 | 160.1 | 189.8 |
| q4 | 48.6 | 45.0 |
| q5 | 155.9 | 146.9 |
| q6 | 33.6 | 32.5 |
| q7 | 315.3 | 304.0 |
| q8 | 396.5 | 385.4 |
| q9 | 27.8 | 14.9 |
| **speedup vs neo4j-community** (geomean, n) | – | – |

