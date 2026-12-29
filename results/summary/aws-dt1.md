# Run `aws-dt1`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neo4j-community': '2026.11.0', 'ladybug': '0.24.1', 'duckpgq': 'duckdb 2.0.1, duckpgq 7e300af593', 'lance-csr': '0.21.0', 'relate': '1.7.0', 'relate-bolt': '1.7.0', 'ladybug4j': '0.1.0 (86912b8, codegen interpreted)', 'ladybug4j-eager': '0.1.0 (86912b8, codegen eager)', 'ladybug4j-bolt': '0.1.0 (86912b8)'}
- Git: {'sha': '8b6de2d3b426dbe8591ee94232cbd4ec27ae628b', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/datetime

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| ts1 | 122.4 | 22.2 | 14.2 | 4.6 | 283.0 | 271.8 | 18.2 | 16.1 | 15.0 |
| ts2 | 126.3 | 20.6 | 13.2 | 9.1 | 303.1 | 290.3 | ~~14.6~~ ✗ | ~~33.2~~ ✗ | ~~16.3~~ ✗ |
| ts3 | 177.9 | 20.4 | 24.2 | n/i | 446.3 | 432.8 | 13.5 | 13.6 | 41.0 |
| ts4 | 152.8 | 16.0 | 12.5 | 6.2 | 423.9 | 411.7 | 9.5 | 8.1 | 7.3 |
| ts5 | 171.7 | 15.7 | 18.6 | 14.5 | 545.0 | 539.4 | 7.1 | 7.1 | 6.5 |
| ts6 | 176.0 | 17.1 | 14.0 | n/i | error | error | 13.1 | 9.5 | error |
| ts7 | 132.1 | 14.8 | 11.3 | 3.1 | 448.4 | 437.4 | 7.2 | 6.9 | 7.5 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 8.35× (7) | 10.00× (7) | 21.57× (5) | 0.37× (6) | 0.38× (6) | 14.28× (6) | 15.88× (6) | 12.81× (5) |

## snb-sf1 — custom/datetime

| query | neo4j-community | ladybug | duckpgq | lance-csr | relate | relate-bolt | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| ts1 | 1.24s | 189.7 | 24.3 | 19.3 | 4.78s | 4.64s | 107.8 | 97.5 | 96.8 |
| ts2 | 1.34s | 177.1 | 24.0 | 20.7 | 5.09s | 4.91s | ~~53.9~~ ✗ | ~~83.7~~ ✗ | ~~86.4~~ ✗ |
| ts3 | 1.90s | 162.4 | 33.3 | n/i | 6.62s | 6.48s | 50.3 | 48.5 | 48.0 |
| ts4 | 1.68s | 134.8 | 21.7 | 17.4 | 6.36s | 6.25s | 40.7 | 35.7 | 32.9 |
| ts5 | 1.84s | 136.5 | 28.6 | 33.5 | 6.74s | 6.66s | 35.2 | 35.0 | 30.8 |
| ts6 | 1.97s | 141.8 | 25.2 | n/i | error | error | 104.1 | 54.7 | error |
| ts7 | 1.47s | 128.7 | 21.7 | 12.4 | 5.78s | 5.64s | 36.2 | 26.8 | 28.8 |
| **speedup vs neo4j-community** (geomean, n) | 1.00× (7) | 10.63× (7) | 63.76× (7) | 76.49× (5) | 0.27× (6) | 0.27× (6) | 29.92× (6) | 36.70× (6) | 37.93× (5) |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | relate | custom/datetime/ts6 | error | RelateNativeError: type error: no such component 'epochMillis' on a localdatetime value |
| snb-sf0.1 | relate-bolt | custom/datetime/ts6 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "message" }: String(BoltString { value: "type error: no such component 'epochMillis' on a  |
| snb-sf0.1 | ladybug4j | custom/datetime/ts2 | ok | mismatch vs neo4j-community: b0: row 0: (22028, 6, 88615, 731639) vs (22028, 5, 85270, 731639) |
| snb-sf0.1 | ladybug4j-eager | custom/datetime/ts2 | ok | mismatch vs neo4j-community: b0: row 0: (22028, 6, 88615, 731639) vs (22028, 5, 85270, 731639) |
| snb-sf0.1 | ladybug4j-bolt | custom/datetime/ts2 | ok | mismatch vs neo4j-community: b0: row 0: (22028, 6, 88615, 731639) vs (22028, 5, 85270, 731639) |
| snb-sf0.1 | ladybug4j-bolt | custom/datetime/ts6 | error | BoltError: unexpected response for PULL: Err(UnknownType("b\"\\xb3I\\xcaK\\xbd'\\x82\\xca#9\\xf1\\xc0\\0\\xb3I\\xcaP\\xb6\\xb3~\\xca\\x10\\xb0v\\0\\0\"")) |
| snb-sf1 | relate | custom/datetime/ts6 | error | RelateNativeError: type error: no such component 'epochMillis' on a localdatetime value |
| snb-sf1 | relate-bolt | custom/datetime/ts6 | error | BoltError: unexpected response for PULL: Ok(Failure(Failure { metadata: BoltMap { value: {BoltString { value: "code" }: String(BoltString { value: "Neo.ClientError.Statement.TypeError" }), BoltString  |
| snb-sf1 | ladybug4j | custom/datetime/ts2 | ok | mismatch vs neo4j-community: b0: row 0: (241847, 6, 967373, 7890933) vs (241847, 5, 962119, 7890933) |
| snb-sf1 | ladybug4j-eager | custom/datetime/ts2 | ok | mismatch vs neo4j-community: b0: row 0: (241847, 6, 967373, 7890933) vs (241847, 5, 962119, 7890933) |
| snb-sf1 | ladybug4j-bolt | custom/datetime/ts2 | ok | mismatch vs neo4j-community: b0: row 0: (241847, 6, 967373, 7890933) vs (241847, 5, 962119, 7890933) |
| snb-sf1 | ladybug4j-bolt | custom/datetime/ts6 | error | BoltError: unexpected response for PULL: Err(UnknownType("b\"\\xb3I\\xcaK\\xbb\\xcd\\x1c\\xca+U#\\xc0\\0\\xb3I\\xcaP\\xb6\\xb3\\x8a\\xca\\x0b4\\xa7\\0\\0\"")) |
