# custom/scan

Control group for the expression groups (`strings`, `math`, `boolean`, `datetime`): the same
tables and 1-hop patterns, with no expression. Each query only counts and sums, or takes min / max
of, the columns those groups read, so it measures what reading and joining the data costs.
A row of the expression heatmap is this scan price plus the expression price. Runs on
`snb`; reference neo4j-community.

| id | what it reads | control for |
|----|---------------|-------------|
| sc1 | every Comment, `sum(length)`: one node table, no pattern | the scan alone |
| sc2 | Message -HAS_CREATOR-> Person, min / max of `Message.length` (INT64) | math m1-m5 |
| sc3 | Message -HAS_CREATOR-> Person, count / min / max of `Message.content` (string) | strings s1 |
| sc4 | Comment -HAS_CREATOR-> Person, min / max of `Comment.creationDate`, `Person.creationDate`, `Person.birthday` | datetime ts1-ts7 |
| sc5 | Person -KNOWS- Person (both directions), min / max of gender, browserUsed, locationIP | boolean b1 |

Why sum / min / max: they are the cheapest aggregates that read every value. A single-table
`count`, `min` or `max` can be answered from column statistics (DuckDB answered a 1M-row
`count`/`min`/`max` in 0.6 ms), so sc1, the only query without a join, uses `sum`.
In sc2-sc5 the aggregate runs over the join output, which statistics cannot answer.

No DECIMAL control: Ladybug (the reference of `custom/decimal`) has no `count`, `sum`, `min` or
`max` over DECIMAL, so it cannot read the column without an expression. `custom/decimal` dc1
(a cast to integer cents) is the cheapest DECIMAL query and serves as that group's floor.
