# Run `cu-1`

- Host: n/a — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1}, 'timeout_s': 120.0, 'measure_budget_s': 300.0, 'drop_caches': False}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `n/i` = not implemented for that engine.

## snb-sf0.1 — custom/boolean

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| b1 | 174.4 | 15.0 | 8.7 | 11.6 | 188.4 |
| b2 | 256.8 | 270.1 | 82.3 | 31.0 | 573.0 |
| b3 | 203.2 | 42.0 | 11.7 | 16.2 | 448.6 |
| b4 | 239.1 | 151.1 | 40.9 | 24.0 | 759.1 |
| b5 | 23.2 | 28.5 | 16.1 | 18.6 | 139.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 2.33× (5) | 6.20× (5) | 7.21× (5) | 0.40× (5) |

## snb-sf0.1 — custom/degrees

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| d1 | 51.2 | 6.0 | 5.8 | 19.7 | 45.9 |
| d2 | 113.4 | 19.5 | 16.6 | 8.8 | 70.0 |
| d3 | 288.5 | 302.8 | 31.6 | 112.6 | 2.62s |
| d4 | 217.5 | 489.6 | 92.6 | 722.6 | 414.8 |
| d5 | 192.2 | 28.6 | 10.3 | 175.6 | 889.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 2.69× (5) | 7.53× (5) | 1.95× (5) | 0.47× (5) |

## snb-sf0.1 — custom/extend

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| e1 | 6.9 | 2.0 | 5.0 | 4.4 | 1.1 |
| e2 | 7.9 | 2.3 | 6.7 | 4.3 | 1.8 |
| e3 | 8.9 | 3.6 | 13.8 | 5.9 | 11.5 |
| e4 | 6.4 | 2.0 | 25.9 | 3.1 | 0.3 |
| e5 | 22.5 | 13.3 | 10.1 | 6.6 | 5.1 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 2.77× (5) | 0.89× (5) | 1.99× (5) | 4.58× (5) |

## snb-sf0.1 — custom/fanout

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| f1 | 180.0 | 46.3 | 35.8 | 20.1 | 55.2 |
| f2 | 117.6 | 26.2 | 15.1 | 26.6 | 25.4 |
| f3 | 88.3 | 12.5 | 25.6 | 10.9 | 40.8 |
| f4 | 22.9 | 11.2 | 17.6 | 6.5 | 9.1 |
| f5 | 15.0 | 5.0 | 9.1 | 4.3 | 5.7 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 3.76× (5) | 3.11× (5) | 5.23× (5) | 2.93× (5) |

## snb-sf0.1 — custom/histogram

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| h1 | 33.0 | 48.2 | 7.0 | 9.4 | 96.7 |
| h2 | 347.2 | 223.8 | 14.4 | 64.0 | 51.3 |
| h3 | 384.4 | 29.8 | 15.0 | 31.1 | 71.1 |
| h4 | 359.8 | 25.2 | 16.2 | 32.6 | 3.56s |
| h5 | 44.9 | 28.7 | 13.4 | 9.3 | 29.6 |
| h6 | 56.6 | 15.2 | 11.9 | 9.8 | 17.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 3.23× (6) | 10.06× (6) | 6.44× (6) | 1.35× (6) |

## snb-sf0.1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| m1 | 126.0 | 9.2 | 9.6 | 9.2 | 821.3 |
| m2 | 188.5 | 66.8 | 36.6 | 17.3 | 775.3 |
| m3 | 252.4 | 53.0 | 40.3 | error | 592.3 |
| m4 | 176.7 | 76.7 | 29.6 | 20.7 | 439.2 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 4.54× (4) | 7.10× (4) | 10.86× (3) | 0.28× (4) |

## snb-sf0.1 — custom/sparse

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| p1 | 175.1 | 7.0 | 14.6 | 19.7 | 26.1 |
| p2 | 73.1 | 3.6 | 11.5 | 10.7 | 21.6 |
| p3 | 63.4 | 2.7 | 11.4 | 8.7 | 22.7 |
| p4 | 65.2 | 1.8 | 12.0 | 8.4 | 22.0 |
| p5 | 925.6 | 20.2 | 15.8 | 46.7 | 14.67s |
| p6 | 918.7 | 3.8 | 10.7 | 27.7 | 7.13s |
| p7 | 1.42s | 2.1 | 11.0 | 32.5 | 9.49s |
| p8 | 1.00s | 1.8 | 11.7 | 30.5 | 7.04s |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (8) | 80.69× (8) | 24.45× (8) | 15.44× (8) | 0.65× (8) |

## snb-sf0.1 — custom/strings

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| s1 | 407.1 | 37.2 | 31.3 | error | 73.6 |
| s2 | 494.7 | 36.1 | 38.1 | error | 21.0 |
| s3 | 288.5 | 216.2 | 44.3 | 519.2 | 13.73s |
| s4 | 36.0 | 5.3 | 17.4 | 10.5 | 16.4 |
| s5 | 98.7 | ~~18.6~~ ✗ | 14.0 | 14.3 | 110.9 |
| s6 | 21.2 | 4.0 | 7.7 | error | 66.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 5.90× (5) | 5.94× (6) | 2.36× (3) | 1.09× (6) |

## snb-sf0.1 — custom/triangles

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| t1 | 930.4 | 31.2 | 32.5 | 75.2 | 4.1 |
| t2 | 1.08s | 76.8 | 105.7 | 152.7 | 9.0 |
| t3 | 144.3 | 145.7 | 53.5 | 97.1 | 10.8 |
| t4 | 513.7 | 13.5 | 116.4 | 55.7 | 3.7 |
| t5 | 1.36s | 88.7 | 93.6 | 36.2 | 72.6 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (5) | 11.95× (5) | 8.74× (5) | 8.53× (5) | 62.53× (5) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | ladybug | custom/strings/s5 | ok | mismatch vs neo4j-community: b0: row 5: (1178, 'I', 1063, 107963) vs (1178, 'I', 1063, 107974) |
| snb-sf0.1 | lance-csr | custom/math/m3 | error | ValueError: Cypher syntax error at line 6, column 21: expected '(', 'IN', 'LIKE', 'ILIKE', 'CONTAINS', 'STARTS', 'ENDS', 'IS', '=', '<>', '!=', '<=', '>=', '<', '>', 'AND', 'OR', ',' or ')', found '^' |
| snb-sf0.1 | lance-csr | custom/strings/s1 | error | ValueError: Cypher syntax error at line 2, column 18: expected '(', 'CASE', '[', '{', 'reduce', 'all', 'any', 'none', 'single', '$', '"', ''', '-', 'true', 'false', 'null' or a name, found '~' |
| snb-sf0.1 | lance-csr | custom/strings/s2 | error | ValueError: Cypher syntax error at line 2, column 18: expected '(', 'CASE', '[', '{', 'reduce', 'all', 'any', 'none', 'single', '$', '"', ''', '-', 'true', 'false', 'null' or a name, found '~' |
| snb-sf0.1 | lance-csr | custom/strings/s6 | error | ValueError: Query planning error: Semantic analysis failed: WHERE clause error: Query planning error: Type mismatch in 'a.lastName + ", "': Utf8 and Utf8 RETURN clause error: Query planning error: Typ |
