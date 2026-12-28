# custom/math: engine notes

| query | engine | status | reason |
|-------|--------|--------|--------|
| m3 | lance-csr | error (unsupported) | no `ln`, `log10`, `exp`, `^`/`pow`, trig functions (only abs, round, floor, ceil, sqrt) |
| m6, m10 | neo4j-community, relate, relate-bolt, lance-csr | not_implemented | Cypher has no DECIMAL type; lance-csr Cypher has no CAST |

DECIMAL (m6, m10): only Ladybug (`CAST(x AS DECIMAL(18,2))`) and DuckDB implement it, so m6 has
no default `.cypher`. Validation then uses the first engine (in registry order) that ran it
as reference, i.e. **ladybug**; duckpgq is checked against it. Ladybug 0.24 cannot aggregate
DECIMAL (`sum`/`min`/`max`/`count(DISTINCT)` reject DECIMAL), so m6 keeps the decimal
arithmetic in the filter and returns `count(*)`.

Syntax-only overrides:
- `m2.ladybug.cypher`: Ladybug's `round` requires the digits argument: `round(x, 0)`
  (values are >= 0, half-up in both).
- `m3.ladybug.cypher`: Ladybug has no `exp()`: `2.718281828459045 ^ x` (equal to 9 significant
  digits; validated).
- Ladybug's `log(x)` is log10 (Neo4j: natural log) - the texts use `ln()`, which means the
  natural log in every engine.
- `m9.ladybug.cypher`: Ladybug types `INT32 - INT64` as SERIAL (then `SERIAL * DOUBLE` fails
  to bind), so `c.length`, `c.id`, `p.id` are cast to INT64 first. Values are unchanged.
- m9: `0 - d` instead of `-d` (lance-csr has no unary minus) in every text.
- duckpgq: integer division is `//`, `pow()` for `^`.

Relate is ~10x slower than the others on m1-m4 (~1 s at SF0.1); recorded as is.

Self-loops (m5, m6): FinBench SF1 has one self-loop TRANSFER (src = dst). Neo4j and
lance-csr never bind the same relationship twice in a pattern (isomorphism), ladybug and
DuckPGQ do (homomorphism), so `t1 = t2` on that edge gave them one extra chain. All texts
now require `a.id <> b.id AND b.id <> c.id`, which rules out edge reuse under both semantics.
