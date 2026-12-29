# custom/decimal: engine notes

| query | engine | status | reason |
|-------|--------|--------|--------|
| all | neo4j-community, relate, relate-bolt | not_implemented | no DECIMAL type; the temporal dataset is not loaded |
| dc5 | lance-csr | not_implemented | `floor` / `ceil` do not accept Decimal128 |
| dc5 | ladybug4j (all modes) | error (engine's own) | `FLOOR over [DECIMAL]` unsupported (86912b8) |

Texts:

- Ladybug (`*.ladybug.cypher`, reference, also used by ladybug4j): constants are typed
  (`CAST(1.0825 AS DECIMAL(5, 4))`). Two Ladybug rules shape the texts: `x * 100` with an
  untyped integer literal overflows "precision greater than 38" once `x` is wider than
  DECIMAL(18, 2), so the scaling factors are typed too (`CAST(100 AS DECIMAL(3, 0))`); and
  `a % b` casts `a` to the type of `b`, so the modulus is DECIMAL(18, 2).
  `CAST(decimal AS INT64)` is only applied to values that are already integral.
- duckpgq: the same expressions in SQL.
- lance-csr: no CAST and no DECIMAL literals, so every comparison and sum is multiplied
  through to integer constants (DECIMAL x INT stays an exact DECIMAL), as in the
  `custom/temporal` ports: e.g. dc4 `(a * 1080 - a * 15 + 25000) * 97 > 900000000`
  (= the fee chain x 100000). `toInteger` truncates, but only integral values are converted.

Validation: the harness compares an integral DECIMAL exactly with an int64 (the 128-bit sums of
Ladybug / DuckDB against lance-csr's int64), see `lb4j_bench.harness.validate`.
