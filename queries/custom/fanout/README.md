# custom/fanout

Stresses raw expansion throughput: many paths are enumerated, but each query ends in an
aggregate (`count(*)`, `count(DISTINCT ...)`, `sum(...)`), so result transfer is never the
bottleneck. Factorized / worst-case-optimal engines can count without materializing paths.

| id | what it isolates |
|----|------------------|
| f1 | 1 hop from every Person to all its Messages; `sum(m.length)` forces a far-end property read |
| f2 | 2 hops KNOWS from every Person (`a <> c`), pure path count |
| f3 | 3 hops KNOWS from ONE high-degree Person (5 bindings = top-5 by degree), no edge reused |
| f4 | 3 hops from ONE popular Tag: Tag <- Message -> creator - KNOWS - friend (+ distinct friends) |
| f5 | 2 hops from ONE Person through its Forums to all co-members (+ distinct co-members) |

Edge uniqueness: Neo4j (and Relate, lance-csr) never reuse a relationship inside one MATCH,
Ladybug uses walk semantics. The texts add the filters (`a <> c`, `b <> d`) that make both
semantics count exactly the same paths (KNOWS is simple and stored once per pair).
