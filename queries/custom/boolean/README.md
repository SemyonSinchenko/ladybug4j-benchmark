# custom/boolean

Complex boolean predicate evaluation (nesting, NOT pushdown, XOR, CASE, IN lists, NULL /
three-valued logic) inside traversals, over node and edge properties.

| id | what it isolates |
|----|------------------|
| b1 | nested AND / OR / NOT over both endpoints of KNOWS (node properties) |
| b2 | XOR chain over three nodes + CASE classification (Person-LIKES->Message-HAS_CREATOR->Person) |
| b3 | predicates mixing edge properties (KNOWS.creationDate, WORK_AT.workFrom) and node properties |
| b4 | NULL handling: `NOT (x AND y)` with NULL x, IS NULL / IS NOT NULL, coalesce, count(prop), CASE on NULL |
| b5 | long IN / NOT IN lists + CASE bucketing in a Comment -> Tag traversal |
| b6 | ladder 0/3: one comparison per Comment -> creator row (baseline) |
| b7 | ladder 1/3: flat chain, 16 comparisons (4 AND-chains joined by OR) |
| b8 | ladder 2/3: nested AND / OR / NOT tree, 31 leaves, depth 6 |
| b9 | ladder 3/3: six nested boolean expressions in the projection (`count(CASE WHEN ...)`), no filter |

b6-b9 form an *expression ladder*: same pattern (`Comment -HAS_CREATOR-> Person`, ~163 k rows
at SF0.1), same input columns, only the expression grows. `b7..b9 minus b6` is then the cost
of evaluating the expression, which is what an interpreted vs. code-generated evaluator
changes. Leaves are cheap integer comparisons / `%` over ids and `length`, so the
expression, not data access, dominates. b9 has no filter (no short-circuit on a selective
first leaf): every expression is evaluated on every row.
