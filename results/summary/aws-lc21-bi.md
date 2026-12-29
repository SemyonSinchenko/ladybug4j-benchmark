# Run `aws-lc21-bi`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'lance-csr': '0.21.0'}
- Git: {'sha': 'b56a06f755b86bb7c29af75de5b9e6054a0df2ff', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — snb-bi

| query | lance-csr |
|---|---:|
| bi1 | 16.6 ? |
| bi2 | 33.5 ? |
| bi3 | 27.4 ? |
| bi4 | 224.0 ? |
| bi5 | 253.5 ? |
| bi6 | 560.4 ? |
| bi7 | 8.8 ? |
| bi8 | 628.3 ? |
| bi9 | 32.4 ? |
| bi10 | n/i |
| bi11 | 50.0 ? |
| bi12 | 47.5 ? |
| bi13 | 225.2 ? |
| bi14 | 1.91s ? |
| bi15 | error |
| bi16 | 264.9 ? |
| bi17 | n/i |
| bi18 | 24.9 ? |
| bi19 | error |
| bi20 | error |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — snb-bi

| query | lance-csr |
|---|---:|
| bi1 | 51.7 ? |
| bi2 | 127.7 ? |
| bi3 | 165.2 ? |
| bi4 | 823.3 ? |
| bi5 | 13.16s ? |
| bi6 | 15.55s ? |
| bi7 | 10.5 ? |
| bi8 | 1.21s ? |
| bi9 | 214.3 ? |
| bi10 | n/i |
| bi11 | 186.7 ? |
| bi12 | 484.7 ? |
| bi13 | 802.9 ? |
| bi14 | 2.32s ? |
| bi15 | error |
| bi16 | 665.2 ? |
| bi17 | n/i |
| bi18 | 413.6 ? |
| bi19 | error |
| bi20 | error |
| **speedup vs neo4j-community** (geomean, n) | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | lance-csr | snb-bi/bi15 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 11, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf0.1 | lance-csr | snb-bi/bi19 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 9, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf0.1 | lance-csr | snb-bi/bi20 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 9, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf1 | lance-csr | snb-bi/bi15 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 11, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf1 | lance-csr | snb-bi/bi19 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 9, column 1). lance-csr doesn't run CALL subqueries or procedures. |
| snb-sf1 | lance-csr | snb-bi/bi20 | error | NotImplementedError: Unsupported Cypher feature: CALL (line 9, column 1). lance-csr doesn't run CALL subqueries or procedures. |
