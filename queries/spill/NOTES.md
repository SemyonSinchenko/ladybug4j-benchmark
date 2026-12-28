# spill: engine notes

All four listed engines (neo4j-community, ladybug, duckpgq, lance-csr) implement all eight
queries; all were ok and valid against neo4j at SNB SF0.1 (dev box, profile `dev-agent`).

## Overrides (syntax only)

- `a1`, `a2`, `pl1` (`.ladybug.cypher`, `.lance-csr.cypher`): `(m:Message)` is written
  `(m:Post:Comment)` (= either label). Nothing else changes.
- All other queries use the default `.cypher` on every Cypher engine (no comments in the
  texts, so lance-csr accepts them as is).
- duckpgq (`.sql`): plain SQL over the edge tables (KNOWS doubled with `UNION ALL` for the
  undirected pattern). `pl1`/`pl2` are written literally in the "edges GROUP BY src, then
  Person LEFT JOIN" shape the planner group targets.

## Semantics notes

- 2-hop KNOWS patterns use `a <> c` everywhere. Neo4j's relationship isomorphism would
  exclude a = c anyway (KNOWS is stored once per pair, no self loops), Ladybug/DuckDB need
  it explicitly.
- `j1`/`j2` re-bind `m` in a second MATCH; this is why they use single labels (`Comment`,
  `Post`): lance-csr cannot re-bind a mixed-label (`:Post:Comment`) variable across MATCH
  clauses (see snb-bi notes).
- `so2` excludes Posts with NULL content (image posts) so NULL ordering never matters.
  String order is binary / code point in every engine (SNB content is BMP text).

## Design notes (why these shapes)

- SNB SF1 base tables are small (Messages ~3 M rows, all string columns together a few
  hundred MB), so a hash join against a base table never needs more than ~0.5 GB in DuckDB:
  its optimizer always builds on the smaller (base) side. Joins with a forced large build side
  therefore join an aggregate with another aggregate or with a large expansion (j1, j2).
- First drafts that Neo4j could not run at SF0.1 even with a 2-4 GiB heap (transaction memory
  pool exhausted, `51N72`) were replaced so that the reference engine runs everything at
  SF0.1: aggregate(2-hop KNOWS) joined back with the 2-hop paths, co-liker pairs joined with
  common-friend pairs, and interest-tag matches joined with friends' replies to Posts. With
  the `dev-agent` heap (1g, ~716 MiB transaction pool) Neo4j also failed on 3.7 M-row sorts
  carrying DATETIME values (hence `so2` sorts by content instead).

## Expected behaviour under `aws-spill` (SF1)

- DuckDB spills to `<db>.duckdb.tmp` next to the read-only database file (default
  `temp_directory`, works for read-only connections); checked at SF0.1 with
  `memory_limit = 64MB`: every query except the planner pair needs spilling there and
  completes (e.g. a2 wrote ~220 MB of temp files). No extra setting is needed.
- Ladybug (0.24.1) reports `spill_to_disk = True`, but a2 and j2 at SF0.1 with a 64 MiB
  buffer pool fail with "buffer pool is full" (read-only and read-write alike), i.e. these
  aggregation/join plans did not spill; expect errors at SF1 with a 1 GiB pool.
- Neo4j Community has no spilling; expect `MemoryPoolOutOfMemoryError` at SF1 on the agg,
  join and sort queries (heap 1g).
- Validation at SF1: when neo4j fails, the report takes the first engine that ran ok
  (registry order: ladybug, duckpgq, lance-csr) as reference.

## Timings at SF0.1 (dev box, neo4j, for the SF1 300 s budget)

a1 1.3 s, a2 1.4 s, j1 5.0 s, j2 2.0 s, pl1 1.7 s, pl2 0.2 s, so1 3.6 s, so2 1.5 s.
Slowest elsewhere: lance-csr a2 8.5 s, ladybug a2 5.6 s.
