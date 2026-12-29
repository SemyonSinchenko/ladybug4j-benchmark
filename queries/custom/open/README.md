# custom/open

Control group: cold start of the **embedded** engines (ladybug, duckpgq, lance-csr, relate,
ladybug4j, ladybug4j-eager); Ladybug is the reference and the 1x column. Neo4j and the Bolt
servers are `not_supported` (`engines = [...]` in each toml): their start-up is a server's.
Runs on `snb`.

Queries have `mode = "cold"` (harness: `src/lb4j_bench/harness/coldstart.py`). Each round
is a fresh worker process. Timed: import of the engine module (and its native library),
`Engine.open` (a JVM engine starts its JVM here), then the query with all rows materialized.
Not timed: the Python interpreter and pyarrow (already loaded, the same for every engine) and
`prepare_params`. Round 0 is an untimed warm-up: it fills the OS page cache and saves the
result for validation. The measured rounds then time the engine's own open work, not the
disk. Each event also records `open_ns` and `query_ns` separately.

| id | first query after open |
|----|------------------------|
| op1 | `RETURN 1`: open alone (an engine that opens lazily pays later) |
| op2 | look up one Person by id: first touch of a node table / index |
| op3 | count that Person's KNOWS friends: first touch of the adjacency (CSR) |

The Person is the one with the most KNOWS edges (the IS 1 rule, one binding).
