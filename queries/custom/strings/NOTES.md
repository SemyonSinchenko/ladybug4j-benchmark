# custom/strings: engine notes

| query | engine | status | reason |
|-------|--------|--------|--------|
| s1, s2 | lance-csr | error (unsupported) | no regex operator `=~` (and no regexp function) in lance-csr 0.20 Cypher |
| s6 | lance-csr | error (unsupported) | no string concatenation (`+` on strings is a type error, no `concat`/`||`) |
| s5 | ladybug | mismatch (real) | `size(string)` counts grapheme clusters, Neo4j / Relate / lance-csr / DuckDB count code points. Differs on content with combining marks (e.g. Devanagari: 65 vs 76 for Comment 1030792275647). Not overridden: there is no code-point length function to switch to. |

Syntax-only overrides:
- `s5.ladybug.cypher`: Ladybug's `substring` is 1-based (Neo4j 0-based) -> start + 1.
- `s1`, `s4` (ladybug / lance-csr): `(m:Post:Comment)` instead of `:Message`.
- Ladybug parses `a + b CONTAINS c` differently from Neo4j; the default texts parenthesize
  concatenations, which is valid for every engine.
- duckpgq: `regexp_full_match` = Cypher `=~` (full-match semantics), `length` counts code points.

Relate is very slow on s3 (`any(e IN a.email ...)` evaluated per path, ~16 s at SF0.1);
that is a result, not a defect of the query.
