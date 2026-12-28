# Vendored temporal transaction-graph generator

`generate.py` is vendored from Ladybug4j
(https://github.com/SemyonSinchenko/ladybug4j, `benchmark/harness/temporal/generate.py`,
commit `ca320f4a6a8d4ce340556651339372702f9fcc81`). The only change: the scale table is
read from `scales.json` next to it (accounts, transfers, persons, companies, merchants and
seed copied from that commit's `benchmark/harness/datasets/datasets-manifest.json`).

It is deterministic (SplitMix64, integer-only): the same scale gives byte-identical CSVs.
`lb4j-bench data prepare temporal <sf>` runs it and converts the CSVs to the canonical
layout; the dataset scale factor is the number of millions of transfers:

| dataset | generator scale | accounts | transfers |
|---|---|---:|---:|
| temporal-sf1 | small | 100,000 | 1,000,000 |
| temporal-sf10 | medium | 1,000,000 | 10,000,000 |
| temporal-sf100 | large | 10,000,000 | 100,000,000 |

`planted.json` (exact counts of planted relay chains, fan-in/out bursts, structuring,
cycles and parallel pairs) is copied to `data/canonical/temporal-sf<N>/planted.json`.
