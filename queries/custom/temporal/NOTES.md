# custom/temporal: engine notes

| engine | status | reason |
|--------|--------|--------|
| neo4j-community, relate, relate-bolt, lance-csr | not_implemented | no DECIMAL type; the dataset (DECIMAL(18,2) amounts) is not loaded into them |

**Texts.** `*.ladybug.cypher` are the Ladybug4j workload's texts verbatim (trailing `;`
removed). `*.sql` (DuckDB) are ports with the same semantics:

- A bare float literal is DOUBLE in Ladybug's Cypher (`t.amount * 1.08` is DOUBLE math) but
  an exact DECIMAL in DuckDB, so the SQL writes `1.08::DOUBLE` there. Explicit
  `CAST(x AS DECIMAL(p, s))` stays exact in both.
- `-[:Transfer*2..K (r, _ | WHERE r.amount >= 15000.00)]->` is a UNION ALL of the 2..K-hop
  joins. Ladybug's variable-length default is walk semantics (edges may repeat), so are plain
  joins; with strictly rising `ts` no edge can repeat anyway. The `all(...)` over
  `properties(rels(p), 'ts')` becomes `e{i}.ts > e{i-1}.ts` per hop, the 24 h span
  `e{k}.ts - e1.ts < INTERVAL 24 HOUR`.
- `(a:Account)-[t:Transfer]->(:Account)` reads only the edge table: every Transfer endpoint is
  an Account, so the node scans add no rows or filters.
- Fixed multi-hop patterns (a14, b01, b02) are plain joins: Ladybug and DuckDB both allow the
  same edge twice in a pattern (homomorphism); b02 excludes it with `o.id <> s.id`.

**Loading.** Ladybug's COPY cannot read Parquet DECIMAL, so tables with DECIMAL columns have
a CSV twin in the canonical layout (`datasets/schema.py`); Ladybug and ladybug4j's writer
load those. Untimed.
