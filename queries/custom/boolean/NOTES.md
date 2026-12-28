# custom/boolean: engine notes

All engines run all queries. Syntax-only rewrites:

- `b2.lance-csr.cypher`: lance-csr has no `XOR` (and cannot compare booleans with `<>`), so
  `x XOR y XOR z` is written as "an odd number of x, y, z is true" via CASE + `% 2`. The
  operands are never NULL here, so the predicate is identical.
- `b2.sql`: DuckDB `xor()` is bitwise on integers only; boolean XOR is written as `<>`.
- `b2.ladybug.cypher`: `(m:Post:Comment)` instead of `:Message`.
- b9: ladder expression k5 is written as `(x AND y) OR (NOT-x AND NOT-y)` rather than a
  boolean equality, because lance-csr cannot compare booleans.
- b6-b9 use only integer `%` / comparisons; Ladybug ids are SERIAL, but `%` and comparisons
  on SERIAL bind fine, so no override is needed.
