# snb-bi notes

## Not implemented / failing (engine x query: reason)

- neo4j-community x bi15: needs GDS (`gds.graph.project.cypher`, `gds.shortestPath.dijkstra`); no plugins installed, no plain-Cypher weighted shortest path.
- neo4j-community x bi19: needs GDS (`gds.shortestPath.dijkstra.stream`, also in the without-precomputation variant).
- neo4j-community x bi20: needs GDS (`gds.shortestPath.dijkstra.stream`, also in the without-precomputation variant).
- ladybug x bi15, bi19, bi20: default text calls GDS procedures; no reference output to validate a port against.
- relate x bi15, bi19, bi20: default text calls GDS procedures; no reference output to validate a port against.
- lance-csr x bi15, bi19, bi20: default text uses CALL (procedures); not supported, and no reference.
- duckpgq x bi15, bi19, bi20: no SQL text; a recursive-CTE Dijkstra is possible but cannot be validated without a reference.
- lance-csr x bi10: a mixed-label variable (`message:Post:Comment`) cannot be re-bound in a later MATCH ("no combination ... consistent"), and putting both HAS_TAG edges in one MATCH enforces relationship uniqueness, which drops rows where the counted tag is the TagClass tag (verified: wrong counts).
- lance-csr x bi17: same re-binding limitation for message1/message2 across MATCH clauses; as a single MATCH the pattern exceeds lance-csr's 64 label/type combinations.

## Semantics notes for the overrides

- Unbounded `[:REPLY_OF*0..]` is written `*0..30` (ladybug: default recursion cap) and
  `*0..20` (lance-csr: maximum supported). Reply trees are 7 deep at SF0.1; check the
  maximum depth before running larger scale factors.
- Neo4j matches a MATCH clause relationship-isomorphically; ladybug does not. Where that
  matters it is written out explicitly (bi17: `person2 <> person3`; bi14 SQL:
  `city1 <> city2`, which only matters if country1 = country2, never in the bindings).
- lance-csr bi5/bi6 re-bind a message by `id` (`{id: messageId}` on `:Post:Comment`)
  because OPTIONAL MATCH from a mixed-label variable is unsupported; Post and Comment ids
  are disjoint in SNB, so this is the same node.
- lance-csr does not accept comments (`//`, `/* */`) at all, so every lance-csr query
  needs an override even when the Cypher is otherwise identical (bi7, bi11, bi18).
- bi16 and bi17 return 0 rows for all 5 official bindings at SF0.1 (tags/dates too sparse),
  so they validate weakly there. They were additionally checked against neo4j with
  ad-hoc bindings that return rows (not committed): bi16 (12 bindings) agreed on every
  engine; bi17 (8 bindings on tags with 12-25 messages, 2 non-empty) agreed on relate,
  ladybug and duckpgq.

## Performance (neo4j, dev box; watch at SF1 ~ 10x)

- bi4: ~5 s per binding at SF0.1 on neo4j (relate ~14 s, ladybug ~7 s): likely well
  over 60 s at SF1.
- bi12: ladybug ~12-20 s per binding at SF0.1 (neo4j ~0.2 s).
- bi17: fast for the official SF0.1 bindings, but on tags with 40-400 messages neo4j ran
  > 8 min or hit the 1 GiB transaction memory limit, and ladybug hit its buffer pool:
  SF1 bindings may be slow.
- bi10 (lance-csr attempt, not committed) enumerated all KNOWS paths up to 4 hops: 30 s per
  binding at SF0.1.
