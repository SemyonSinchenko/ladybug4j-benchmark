# custom/factorization

The factorization challenge: queries whose answer is a count or an aggregate over many
paths. A factorized engine can compute it from per-node counts (e.g. a 3-star count is a sum
of degree products) without enumerating the paths; a row-at-a-time engine enumerates them all.

| id | what it isolates |
|----|------------------|
| fz1 | 3 hops KNOWS from 100 Persons, path count (no edge reused: `a <> c`, `b <> d`) |
| fz2 | 4 hops KNOWS from 1 Person, path count (no edge reused) |
| fz3 | `a <> c`: two different Persons sharing an interest Tag, path count |
| fz4 | sum / avg: Person-KNOWS-Person<-Post, count, `sum` and `avg` of the Post length |
| fz5 | GROUP BY a: 2-hop KNOWS paths per start Person, top 10 |
| fz6 | GROUP BY b: 2-hop KNOWS paths per middle Person, top 10 |
| fz7 | 3-star around a Person: a friend, an interest Tag and an employer Company |

The 3- and 4-hop queries start from a seed sample (the same sampling as `custom/frontier`):
counting all 3- or 4-hop KNOWS paths is billions of paths at SF1, which a path-enumerating
engine cannot finish within the time limit.

Edge uniqueness: Neo4j (and Relate, lance-csr) never reuse a relationship inside one MATCH,
Ladybug uses walk semantics. The texts add the filters that make both count the same paths:
`a <> c` and `b <> d` for 3 hops; for 4 hops also `c <> e` and `NOT (a = d AND b = e)`
(the first and the last edge are the same pair).
