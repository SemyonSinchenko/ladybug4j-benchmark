# custom/temporal

Data-heavy temporal / AML workload on a generated transaction graph (`-d temporal-sf1`,
`temporal-sf10`: 1M / 10M Transfer edges). Ported from Ladybug4j's temporal workload
(https://github.com/SemyonSinchenko/ladybug4j, `benchmark/harness/workload/temporal`, commit
`ca320f4`); the dataset generator is vendored in `src/lb4j_bench/datasets/temporal/`.

Schema: `Account(id, createdAt)`, `Transfer(Account -> Account; ts TIMESTAMP,
amount DECIMAL(18,2), currency, channel)`, plus `Person`, `Company`, `Merchant`, `Owns`,
`SignedIn`, `Withdraw`. Out-degrees are Zipf-distributed (capped at 5% of the accounts),
timestamps cover 2024, amounts 1.00..20000.00, and AML patterns are planted (relay chains of
2-4 hops, fan-in / fan-out bursts, structuring, 3-cycles, parallel pairs; exact counts in
`data/canonical/temporal-sf<N>/planted.json`).

Every query `xNN` has a **control twin `xNN_ctl`**: the same query without its time predicate
(window, interval or time ordering). `xNN` vs `xNN_ctl` isolates the cost of the temporal
predicate; the twins scan the same edges.

| ids | what they isolate |
|-----|-------------------|
| a01-a03 | time-window scans of 1% / 10% / 50% of the transfers, with grouped count / sum of cents |
| a04 | structuring: per account and `date_trunc('day')`, >= 5 transfers of 9000..10000 |
| a05 | velocity: transfer time minus the sender's `createdAt` < 7 days (edge vs node timestamp) |
| a06, a08, a10 | CASE risk scores (aggregated or as a filter) over amount, channel, currency, time |
| a07, a09, a15 | exact DECIMAL fee / score arithmetic (`amount * 1.08 - amount * 0.015 + 25 > ...`) |
| a11-a13 | sparse DECIMAL amount bands: 1%, 0.1%, 0.01% of the transfers |
| a14 | sparse two-hop: both hops in a 0.1% amount band |
| b01 | relay pairs: second hop 0-6 h after the first, forwarding 90.9..100% of the amount |
| b02 | fan-in bursts: >= 19 distinct other senders into one account within 1 h |
| c01-c09 | variable-length time-respecting paths, 2..2 / 2..3 / 2..4 hops, amount >= 15000 on every hop, strictly rising `ts`, first-to-last span < 24 h; each as exists (distinct sources), count (paths) and endpoints (sources < 1000) |

**Engines.** Amounts are DECIMAL(18,2), as in AML systems. Only engines with a DECIMAL type
load the dataset: ladybug, duckpgq, lance-csr (from 0.21.0, reading the Parquet DECIMAL column
through Arrow), ladybug4j (all modes). Neo4j and Relate (both modes) are recorded as not
implemented. The Cypher texts are Ladybug's (`*.ladybug.cypher`, used by ladybug4j as well);
`*.lance-csr.cypher` are lance-csr ports; `*.sql` are DuckDB ports. Validation
reference: ladybug. See NOTES.md for the semantics of the ports.
