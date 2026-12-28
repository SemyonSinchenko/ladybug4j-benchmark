# custom/histogram

Join conditions *across* the pattern that a histogram / sort-based (or factorized) optimizer
can exploit, versus a trivially factorizable control. All but h6 use the same star: two KNOWS
edges around a middle Person `b` (about 1.6 M paths at SF0.1); only the predicate changes.

| id | predicate | what it isolates |
|----|-----------|------------------|
| h1 | `a.gender = 'male' AND c.gender = 'female'` | CONTROL: independent per-endpoint filters, factorizes to count(a) x count(c) per b |
| h2 | `a.browserUsed = c.browserUsed AND a <> c` | equality across the endpoints (hash/group factorizable) |
| h3 | `a.birthday < c.birthday` | inequality across the endpoints (sort / histogram per b) |
| h4 | `k1.creationDate < k2.creationDate` | inequality across the two EDGES (temporal path) |
| h5 | `a.birthday < b.birthday < c.birthday` | monotone chain: per b, count(a below) x count(c above) |
| h6 | `a.creationDate < f.creationDate` on Person-KNOWS-Person<-HAS_MODERATOR-Forum | inequality across two different labels |

Strict inequalities exclude `a = c` / `k1 = k2`, so walk (Ladybug) and edge-unique (Neo4j)
semantics agree without extra filters. h6 uses moderated Forums instead of Messages because
the Message variant (3.7 M paths at SF0.1) would take minutes on Neo4j at SF1.
