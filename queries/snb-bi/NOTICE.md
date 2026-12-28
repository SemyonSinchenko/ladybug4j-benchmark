# Attribution

The Cypher queries `bi*.cypher` are taken from the LDBC SNB Business Intelligence
workload reference implementation, https://github.com/ldbc/ldbc_snb_bi
(`neo4j/queries/bi-<n>.cypher`; Apache License 2.0, Copyright LDBC Council).
The SQL texts `bi*.sql` (duckpgq) were written for this repository's normalized
table layout, using the Umbra/PostgreSQL queries of the same repository
(`umbra/queries/bi-<n>.sql`, Apache License 2.0) as a guide. Engine-specific overrides
(`bi*.<engine>.cypher`) only change syntax the engine does not support, keeping
results identical (see the header comment of each override and `NOTES.md`).

Parameters: official substitution parameters (`data/canonical/<ds>/params/bi-<n>[a].parquet`),
variant `a` where a/b exist, first 5 rows in file order.

## Edits to the official Neo4j texts

- `bi1`–`bi9`, `bi11`–`bi18`: unchanged.
- `bi10`: APOC is not installed (Neo4j Community without plugins). The two
  `apoc.path.subgraphNodes` calls (persons within `maxPathDistance` KNOWS hops minus
  persons within `minPathDistance - 1` hops, start person excluded) are replaced by
  `MATCH p = ANY SHORTEST (startPerson)-[:KNOWS]-{1,4}(expertCandidatePerson:Person)`
  plus `WHERE $minPathDistance <= length(p) <= $maxPathDistance` (written as two
  comparisons). Quantifier bounds cannot be parameters, so the search is capped at 4
  hops; every official binding uses min 3 / max 4. The rest of the query is unchanged.
- `bi15`: official `bi-15.cypher`, unchanged; needs the Graph Data Science plugin
  (not available) and fails on every engine.
- `bi19`, `bi20`: official `bi-19-without-precomputation.cypher` /
  `bi-20-without-precomputation.cypher`, unchanged. Despite the name they still call
  `gds.shortestPath.dijkstra.stream` (anonymous GDS projection), so they are not plain
  Cypher; they fail on every engine.
