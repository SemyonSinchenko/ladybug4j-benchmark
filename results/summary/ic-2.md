# Run `ic-2`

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
- Suite: {'rounds': 1, 'warmup': {'max_rounds': 1}, 'timeout_s': 120.0, 'measure_budget_s': 300.0, 'drop_caches': False}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.20.0', 'relate': '1.7.0'}
- Git: {'sha': '912efb3b1cdd5b0161c4e9d0d825e6a6db6c1708', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `n/i` = not implemented for that engine.

## snb-sf0.1 — snb-interactive

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate |
|---|---:|---:|---:|---:|---:|
| ic1 | 22.8 | 8.9 | 26.4 | 45.3 | 2.6 |
| ic2 | 51.0 | 10.3 | 20.0 | 23.1 | 57.5 |
| ic3 | 140.5 | 89.0 | 32.9 | 81.4 | 417.2 |
| ic4 | 43.0 | 11.4 | 9.9 | 40.4 | 67.3 |
| ic5 | 451.1 | 301.7 | 22.7 | 68.8 | 634.5 |
| ic6 | 132.4 | 24.9 | 10.1 | 16.2 | 423.7 |
| ic7 | 15.9 | 42.1 | 21.7 | 35.2 | 8.8 |
| ic8 | 9.5 | 2.8 | 13.1 | 6.9 | 3.6 |
| ic9 | 127.7 | 96.7 | 29.3 | 34.3 | 298.4 |
| is1 | 4.0 | 1.5 | 1.6 | 2.0 | 0.2 |
| is2 | 6.1 | 66.9 | 19.6 | 21.0 | 2.2 |
| is3 | 7.9 | 1.0 | 3.0 | 2.3 | 1.3 |
| is4 | 3.3 | 10.4 | 1.7 | 4.1 | 0.1 |
| is5 | 2.5 | 2.0 | 1.6 | 3.2 | 0.1 |
| is6 | 2.9 | 19.2 | 8.1 | 5.4 | 0.1 |
| is7 | 3.5 | 3.5 | 10.2 | 6.6 | 1.5 |
| ic10 | 93.8 | 34.4 | 22.6 | 58.9 | 193.4 |
| ic11 | 21.4 | 3.1 | 12.2 | 20.3 | 17.4 |
| ic12 | 160.3 | 74.9 | 41.5 | 1.44s | 283.0 |
| ic13 | 5.2 | 1.0 | 31.1 | 2.0 | 0.2 |
| ic14 | 74.0 | 30.9 | 414.2 | 109.7 | 132.1 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (21) | 1.69× (21) | 1.59× (21) | 1.18× (21) | 2.40× (21) |

