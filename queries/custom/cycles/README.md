# custom/cycles

Cyclic patterns beyond triangles (`custom/triangles`): worst-case-optimal joins and
intersection-based expansion vs. binary joins. Each query counts the cycles through a seed
sample of 100 Persons (the same sampling as `custom/frontier`): vertex `a` (or `p1`) is the
seed, and id order breaks the remaining symmetry, so a cycle is counted once per seed on it.

| id | what it isolates |
|----|------------------|
| c1 | KNOWS 4-cycles a-b-c-d-a (`b.id < d.id` fixes the direction) |
| c2 | KNOWS rhombi: a 4-cycle with the chord a-c (`b.id < d.id`); a 4-clique contains several |
| c3 | KNOWS 4-cliques (`b.id < c.id < d.id`) |
| c4 | Persons with two interest Tags in common with the seed: Person-Tag 4-cycles (`t1.id < t2.id`) |

Why anchored: the global counts (every cycle in the graph, each once) took Neo4j 242 s (c1),
162 s (c2), 46 s (c3) and more than the 300 s limit (c4) per execution at SF1, too close to or
past the limit to compare against.

Edge uniqueness: the id order and the `<>` filters make every vertex of a match distinct, and
KNOWS is simple and stored once per pair, so no edge can repeat: Neo4j's relationship
uniqueness and Ladybug's walk semantics count the same subgraphs.
