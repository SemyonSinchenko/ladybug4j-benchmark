# Attribution

The Cypher queries `ic1.cypher` … `ic13.cypher` and `is1.cypher` … `is7.cypher` are taken
from the LDBC SNB Interactive v2 reference implementations,
https://github.com/ldbc/ldbc_snb_interactive_v2_impls (`cypher/queries/interactive-complex-*.cypher`
and `interactive-short-*.cypher`), Apache License 2.0, Copyright 2020-2026 Linked Data
Benchmark Council. Only the read queries are used (no updates / deletes).

The SQL texts `*.sql` (duckpgq) are written for this repository's table layout; several are
adapted from the same repository's `postgres/` and `umbra/` query implementations
(Apache License 2.0, same copyright). Engine-specific overrides (`*.<engine>.cypher`) only
change syntax the engine does not support (see NOTES.md).

## Edits to the official Cypher texts

Every change relative to the upstream files (all needed because Neo4j 2026.11 rejects the
original text, our schema differs, or the result must be a deterministic scalar/list column):

- **ic1**: university / company entries `[name, year, place]` are mixed-type lists; the year is
  wrapped in `toString(...)` (the upstream Postgres impl does the same: `classYear::text`)
  because result columns must be well-typed lists. Both `collect(...)` lists are wrapped in
  `coll.sort(...)` so the list order is deterministic across engines.
- **ic7**: `latestLike.likeTime - latestLike.msg.creationDate` (epoch-millis arithmetic in the
  upstream schema) is replaced by
  `duration.inSeconds(latestLike.msg.creationDate, latestLike.likeTime).milliseconds`, because
  timestamps are stored as DATETIME here and Neo4j cannot subtract DATETIME values.
- **ic10**: `datetime({epochMillis: friend.birthday})` is replaced by `friend.birthday`, because
  `birthday` is stored as DATE here (it has `.month` / `.day` directly).
- **ic12**: `collect(DISTINCT tag.name)` is wrapped in `coll.sort(...)` (deterministic list order).
- **ic14**: replaced entirely. The upstream v2 text calls the Graph Data Science library
  (`gds.graph.project.cypher`, `gds.shortestPath.dijkstra`) and APOC, which Neo4j Community does
  not ship. `ic14.cypher` is an original plain-Cypher implementation of the **Interactive v1**
  IC14 definition (all unweighted shortest KNOWS paths, weighted by reply interactions); see
  NOTES.md. It is not upstream text.

Header comments (`// Qn. …`, `:params` examples) are kept as in upstream.
