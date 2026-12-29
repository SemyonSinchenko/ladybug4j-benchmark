# custom/temporal: engine notes

| engine | status | reason |
|--------|--------|--------|
| neo4j-community, relate, relate-bolt | not_implemented | no DECIMAL type; the dataset (DECIMAL(18,2) amounts) is not loaded into them |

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

**lance-csr ports** (`*.lance-csr.cypher`, lance-csr 0.21.0; syntax only, same results as Ladybug):

- lance-csr has no `CAST`, `timestamp()`, `INTERVAL`, `duration` or `date_trunc`: timestamp
  literals are `datetime('...Z')` (UTC, the canonical timestamps are naive UTC);
  `CAST(x * 100 AS INT64)` is `toInteger(x * 100)`; `date_trunc('day', ts)` is
  `datetime(date(ts))`; `x - y < INTERVAL('n')` is `date_part('epoch', x) -
  date_part('epoch', y) < <seconds>` (epoch as DOUBLE with microsecond resolution).
- Exact DECIMAL arithmetic (a07, a09, a15): with no DECIMAL literal, each inequality is
  multiplied through by 100 or 1000 so every constant is an integer
  (`t.amount * 1080 - t.amount * 15 + 25000 > 9500000` for a09); DECIMAL × integer stays an
  exact DECIMAL in lance-csr. `CAST(n AS DECIMAL(18, 2))` comparisons become integer literals
  (exact). Bare float literals (`t.amount * 1.08`) are DOUBLE math, as in Ladybug.
- Quantified path predicates become list predicates over `relationships(p)`; the rising-`ts`
  and 24 h span checks index that list (0-based).
- Path semantics: lance-csr's variable-length hops never reuse a relationship (trail), Ladybug's
  may (walk). With strictly rising `ts` no edge can repeat, so c01-c09 keep `*2..K`. Their
  controls have no `ts` predicate. The generator never emits a self-loop, so 2-hop walks are
  trails (c01-c03_ctl keep `*2..2`), and distinct sources are the same under both semantics
  (c04_ctl, c07_ctl keep `*2..K`; a walk that repeats an edge starts with a 2-hop trail). Path
  counts and endpoint pairs over 3+ hops differ: c05_ctl, c08_ctl (counts) and c06_ctl, c09_ctl
  (endpoints) are written as one fixed-length chain of separate `MATCH` clauses per length (which
  lets a relationship repeat), summed with `WITH ... count(*)` or combined with `UNION`, like the
  `*.sql` ports' UNION ALL.
- `count(DISTINCT a)` is `count(DISTINCT a.id)`.

**Loading.** Ladybug's COPY cannot read Parquet DECIMAL, so tables with DECIMAL columns have
a CSV twin in the canonical layout (`datasets/schema.py`); Ladybug and ladybug4j's writer
load those. Untimed.
