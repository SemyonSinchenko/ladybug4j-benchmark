# custom/extend

Selective entry points: a point lookup by `id` (indexed in Neo4j, primary key elsewhere),
then a k-hop expansion with filters. Little data is touched, so these measure lookup +
per-query overhead + short expansions rather than scan throughput.

| id | what it isolates |
|----|------------------|
| e1 | Person by id -> 1 hop to its Messages, filter on Message date |
| e2 | Person by id -> 2 hops KNOWS, filter friends-of-friends (gender, birthday), count distinct |
| e3 | Person by id -> KNOWS (edge date filter) -> friends' Posts -> Tags; top 10 tags |
| e4 | Post by id -> reply tree via variable-length `REPLY_OF*1..4`; replies and distinct repliers |
| e5 | Forum by id -> members -> KNOWS -> friends' Cities (cross-node filter); top 10 cities |

Bindings: 5 Persons with KNOWS degree 40..60 (lowest ids), the 5 Posts with most direct
replies, the 5 largest Forums. Expected Neo4j latency is well below 0.1 s even at SF1; that
is inherent to point queries.
