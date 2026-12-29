# NeuG 0.4.1: what it lacks, and how the benchmark treats it

Verified 2026-12-29 against the published wheel `neug==0.4.1` (engines/neug.py, loaders/neug.py).

- **No NULL properties.** Import stores a type default for NULL (documented: "prevents Null
  values"): an empty `content` is `''`, not NULL. Queries that test or skip NULLs (count(col),
  min over text, coalesce over content/imageFile, BI 1 length buckets) give different
  results: recorded as mismatches, never "fixed".
- **No DECIMAL**: temporal / decimal groups and math m6/m10 are not_implemented (as Neo4j).
- **Small function set**: no coalesce, round, floor, sqrt, ln, substring, regex `=~`, string
  `+`/concat, size, range, all/any list predicates, list comprehensions, date_trunc,
  epoch_ms, EXISTS subqueries, shortest paths, UNION ALL with > 2 branches. Their errors stay.
  Only exact rewrites are ported: `coalesce(a, b)` -> `CASE WHEN a IS NULL THEN b ELSE a END`
  (`*.neug.cypher`). `CAST(double AS INT64)` rounds half-to-even, so `round()` (half-up) has no
  exact rewrite.
- **Falls back to Ladybug's overrides** (`override_fallbacks = ("ladybug",)`): same Kuzu-derived
  dialect (one label per table: `Post:Comment` for Message).
- **Arrow output**: DATE comes back as timestamp[ms] and unaliased columns as `_0_p.id`;
  `normalize_result` fixes both for validation only.
- Embedded (AP) queries are single-threaded in this release (NeuG's docs); `max_thread_num` only
  sets query capacity. Spill groups: not_supported (graph held in memory, no out-of-core
  execution documented).
- Parquet import needs the official extension: `INSTALL PARQUET; LOAD PARQUET` (downloaded
  once at setup). NeuG rejects Kuzu's `MANY_MANY` keyword in CREATE REL TABLE.
