# custom/strings

String functions in predicates and aggregates, on Message content (long, partly non-ASCII),
Tag names, Person names and e-mail lists.

| id | what it isolates |
|----|------------------|
| s1 | regex `=~` (full match, char class + quantifier) on all Message content, with creators |
| s2 | regex `=~` with `(?i)` and alternation on friends' Comments, grouped by browser |
| s3 | STARTS WITH / ENDS WITH / CONTAINS on content + `any(e IN email WHERE e ENDS WITH ...)` in a 2-hop traversal |
| s4 | toLower / toUpper case-insensitive match on Tag names, grouped by `toUpper(name)` |
| s5 | `substring` + `size` on Comment content: group by initial, total / max length |
| s6 | string concatenation (`+`) in a cross-node predicate and in an aggregate |

See NOTES.md for unsupported engine x query combinations and known semantic differences.
