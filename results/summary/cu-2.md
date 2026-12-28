# Run `cu-2`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1}, 'timeout_s': 120.0, 'measure_budget_s': 300.0, 'drop_caches': False}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `n/i` = not implemented for that engine.

## snb-sf0.1 — custom/boolean

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| b1 | 126.2 | 7.3 | 4.3 | 6.4 | 70.0 |
| b2 | 212.4 | 91.5 | 35.9 | 25.2 | 390.3 |
| b3 | 157.2 | 13.8 | 5.3 | 10.1 | 207.7 |
| b4 | 171.0 | 44.6 | 18.9 | 13.8 | 474.2 |
| b5 | 28.8 | 24.2 | 11.3 | 9.4 | 186.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 4.61× (5) | 10.34× (5) | 9.96× (5) | 0.53× (5) |

## snb-sf0.1 — custom/degrees

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| d1 | 20.0 | 4.7 | 2.9 | 10.6 | 47.7 |
| d2 | 68.4 | 13.3 | 9.2 | 5.5 | 36.3 |
| d3 | 223.4 | 200.7 | 20.2 | 72.7 | 2.02s |
| d4 | 163.0 | 362.3 | 58.8 | 382.8 | 192.6 |
| d5 | 86.1 | 11.6 | 5.4 | 117.4 | 404.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 2.42× (5) | 7.62× (5) | 1.86× (5) | 0.44× (5) |

## snb-sf0.1 — custom/extend

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| e1 | 5.2 | 1.4 | 2.9 | 4.1 | 0.4 |
| e2 | 5.5 | 0.8 | 3.8 | 3.9 | 0.9 |
| e3 | 6.8 | 1.7 | 5.3 | 4.5 | 5.5 |
| e4 | 5.2 | 0.8 | 12.2 | 3.4 | 0.4 |
| e5 | 11.6 | 6.2 | 4.9 | 6.7 | 2.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 4.19× (5) | 1.27× (5) | 1.48× (5) | 5.99× (5) |

## snb-sf0.1 — custom/fanout

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| f1 | 97.3 | 24.2 | 15.6 | 17.6 | 37.2 |
| f2 | 79.4 | 10.5 | 7.6 | 27.4 | 16.4 |
| f3 | 52.7 | 6.4 | 16.8 | 11.4 | 19.8 |
| f4 | 17.4 | 5.7 | 9.5 | 5.6 | 5.8 |
| f5 | 13.2 | 2.0 | 5.7 | 5.1 | 6.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 5.53× (5) | 3.87× (5) | 3.60× (5) | 2.89× (5) |

## snb-sf0.1 — custom/histogram

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| h1 | 28.0 | 20.6 | 4.9 | 9.8 | 74.5 |
| h2 | 180.3 | 100.4 | 6.5 | 42.4 | 27.0 |
| h3 | 194.4 | 11.6 | 8.6 | 25.7 | 36.5 |
| h4 | 288.9 | 8.9 | 9.0 | 33.3 | 2.49s |
| h5 | 35.6 | 10.7 | 5.8 | 9.2 | 22.1 |
| h6 | 45.9 | 6.9 | 6.7 | 10.4 | 13.9 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 5.56× (6) | 12.95× (6) | 4.89× (6) | 1.42× (6) |

## snb-sf0.1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| m1 | 94.0 | 4.2 | 4.8 | 9.4 | 333.0 |
| m2 | 159.2 | 29.3 | 16.9 | 17.2 | 556.9 |
| m3 | 128.5 | 21.8 | 21.3 | error | 336.7 |
| m4 | 102.5 | 37.3 | 14.8 | 16.2 | 315.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 6.67× (4) | 9.36× (4) | 8.36× (3) | 0.32× (4) |

## snb-sf0.1 — custom/sparse

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| p1 | 91.8 | 3.5 | 8.1 | 15.6 | 25.3 |
| p2 | 59.3 | 1.4 | 5.9 | 6.5 | 26.3 |
| p3 | 55.4 | 1.3 | 5.6 | 8.4 | 22.6 |
| p4 | 53.2 | 1.6 | 5.9 | 5.6 | 23.3 |
| p5 | 710.7 | 9.8 | 7.1 | 38.5 | 7.60s |
| p6 | 637.4 | 3.1 | 6.2 | 26.6 | 6.41s |
| p7 | 626.7 | 1.6 | 6.3 | 24.7 | 6.30s |
| p8 | 730.0 | 1.3 | 5.6 | 28.0 | 6.29s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 91.61× (8) | 32.84× (8) | 13.28× (8) | 0.51× (8) |

## snb-sf0.1 — custom/strings

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| s1 | 234.5 | 21.4 | 20.6 | error | 77.9 |
| s2 | 233.0 | 27.1 | 20.8 | error | 23.5 |
| s3 | 142.1 | 144.8 | 17.8 | 254.7 | 11.43s |
| s4 | 22.1 | 3.9 | 6.9 | 6.2 | 14.5 |
| s5 | 56.0 | ~~15.3~~ ✗ | 6.7 | 14.4 | 105.6 |
| s6 | 15.7 | 3.2 | 3.2 | error | 62.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 4.82× (5) | 7.15× (6) | 1.98× (3) | 0.65× (6) |

## snb-sf0.1 — custom/triangles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| t1 | 378.0 | 21.6 | 11.5 | 50.6 | 3.8 |
| t2 | 699.9 | 55.3 | 38.7 | 126.0 | 7.2 |
| t3 | 89.5 | 95.1 | 20.7 | 52.9 | 10.9 |
| t4 | 355.3 | 9.6 | 46.3 | 34.0 | 3.8 |
| t5 | 916.7 | 65.5 | 33.9 | 26.8 | 60.0 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 10.15× (5) | 13.97× (5) | 7.58× (5) | 40.88× (5) |

## finbench-sf0.1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| m5 | 260.9 | 8.0 | 6.4 | 9.1 | 122.3 |
| m6 | n/i | 6.9 | 6.6 | n/i | n/i |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (1) | 32.76× (1) | 41.04× (1) | 28.76× (1) | 2.13× (1) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | ladybug | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 5: (1178, 'I', 1063, 107963) vs (1178, 'I', 1063, 107974) |
| snb-sf0.1 | lance-csr | custom/math/m3 | error | ValueError: Cypher syntax error at line 6, column 21: expected '(', 'IN', 'LIKE', 'ILIKE', 'CONTAINS', 'STARTS', 'ENDS', 'IS', '=', '<>', '!=', '<=', '>=', '<', '>', 'AND', 'OR', ',' or ')', found '^' |
| snb-sf0.1 | lance-csr | custom/strings/s1 | error | ValueError: Cypher syntax error at line 2, column 18: expected '(', 'CASE', '[', '{', 'reduce', 'all', 'any', 'none', 'single', '$', '"', ''', '-', 'true', 'false', 'null' or a name, found '~' |
| snb-sf0.1 | lance-csr | custom/strings/s2 | error | ValueError: Cypher syntax error at line 2, column 18: expected '(', 'CASE', '[', '{', 'reduce', 'all', 'any', 'none', 'single', '$', '"', ''', '-', 'true', 'false', 'null' or a name, found '~' |
| snb-sf0.1 | lance-csr | custom/strings/s6 | error | ValueError: Query planning error: Semantic analysis failed: WHERE clause error: Query planning error: Type mismatch in 'a.lastName + ", "': Utf8 and Utf8 RETURN clause error: Query planning error: Typ |
