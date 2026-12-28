# Run `cx-dev2`

- Host: <!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
    <head>
        <meta content="text/html; charset=utf-8" http-equiv="Content-Type" />
        <meta http-equiv="X-UA-Compatible" content="IE=edge;chrome=1">
        <meta content="no-cache" http-equiv="Pragma" />
        <title>Waiting...</title>
        <script type="text/javascript">
            var pageName = '/';
            top.location.replace(pageName);
        </script>
    </head>
    <body></body>
</html> — 13th Gen Intel(R) Core(TM) i5-1335U, 12 CPUs, 38.8 GiB, Ubuntu 26.04.1 LTS, kernel 7.3.9-300.fc45.x86_64
- Profile `dev-agent`, limits `{'name': 'none'}`
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1, 'budget_s': 5.0}, 'timeout_s': 120.0, 'measure_budget_s': 5.0, 'drop_caches': False}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0', 'relate-bolt': '1.7.0', 'ladybug4j': '0.1.0 (7ec36e8)', 'ladybug4j-bolt': '0.1.0 (7ec36e8)'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| b6 | 94.7 | 4.4 | 4.8 | 18.2 | 13.8 | 16.9 | 102.9 | 136.5 |
| b7 | 164.2 | 29.2 | 17.8 | 15.7 | 605.6 | 613.6 | 279.1 | 344.3 |
| b8 | 396.0 | 38.9 | 25.3 | 16.9 | 973.5 | 972.8 | 321.0 | 316.5 |
| b9 | 309.9 | 43.4 | 25.9 | 20.6 | 538.7 | 543.5 | 160.4 | 190.1 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (4) | 9.70× (4) | 13.59× (4) | 11.78× (4) | 0.81× (4) | 0.77× (4) | 1.07× (4) | 0.91× (4) |

## snb-sf0.1 — custom/math

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| m7 | 70.8 | 12.5 | 9.4 | 5.9 | 104.1 | 96.8 | 53.3 | 58.9 |
| m8 | 83.3 | 16.0 | 10.0 | 7.0 | 267.7 | 274.0 | 202.1 | 179.7 |
| m9 | 145.0 | error | 24.4 | 12.9 | 461.8 | 484.0 | error | error |
| m10 | n/i | 50.0 | 14.7 | n/i | n/i | n/i | 92.6 | 35.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (3) | 5.44× (2) | 7.20× (3) | 11.72× (3) | 0.41× (3) | 0.41× (3) | 0.74× (2) | 0.75× (2) |

## finbench-sf0.1 — custom/timepaths

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| tp1 | 415.1 | 10.1 | 7.7 | ~~10.8~~ ✗ | 224.5 | 222.0 | 160.3 | 139.5 |
| tp2 | 419.7 | 20.9 | 8.8 | ~~13.7~~ ✗ | 505.0 | 500.9 | 164.3 | 173.8 |
| tp3 | 173.9 | 9.4 | 7.0 | 9.7 | 150.0 | 150.6 | 178.8 | 142.9 |
| tp4 | n/i | 13.1 | 11.0 | n/i | n/i | n/i | 120.3 | 92.7 |
| tp5 | 96.0 | 20.7 | 7.7 | 9.7 | 152.5 | 143.7 | 113.3 | 145.1 |
| tp6 | 161.0 | 26.8 | 8.7 | 13.4 | 13.3 | 14.7 | 176.2 | 97.0 |
| tp7 | 157.5 | 7.4 | 6.6 | 6.2 | 90.4 | 96.3 | 74.0 | 76.4 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (6) | 14.43× (6) | 26.61× (6) | 15.24× (4) | 1.69× (6) | 1.67× (6) | 1.48× (6) | 1.64× (6) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | ladybug | custom/math/m9 | error | RuntimeError: Binder exception: Function * did not receive correct arguments: Actual:   (SERIAL,DOUBLE) Expected: (INT128,INT128) -> INT128           (INT64,INT64) -> INT64           (INT32,INT32) ->  |
| snb-sf0.1 | ladybug4j | custom/math/m9 | error | QueryError: LBJ-client-binder: Binder exception: Function * did not receive correct arguments: Actual:   (SERIAL,DOUBLE) Expected: (INT128,INT128) -> INT128           (INT64,INT64) -> INT64            |
| snb-sf0.1 | ladybug4j-bolt | custom/math/m9 | error | BoltError: Neo4j error `Neo.ClientError.Statement.SemanticError`: Binder exception: Function * did not receive correct arguments: Actual:   (SERIAL,DOUBLE) Expected: (INT128,INT128) -> INT128          |
| finbench-sf0.1 | lance-csr | custom/timepaths/tp1 | ok | mismatch vs neo4j-community: b0: row 0: (220622750000.0, 43764) vs (220645695000.0, 43768) |
| finbench-sf0.1 | lance-csr | custom/timepaths/tp2 | ok | mismatch vs neo4j-community: b0: row 0: (303967542000.0, 60909) vs (304043641000.0, 60924) |
