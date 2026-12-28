# custom/sparse

Very selective filters inside one fixed multi-hop pattern,
`(f:Person)-[:KNOWS]-(p:Person)-[l:LIKES]->(m:Message)-[:HAS_CREATOR]->(c:Person)`
(about 6.4 M paths unfiltered at SF0.1). Only the filter moves:

| id | filter on | selectivity |
|----|-----------|-------------|
| p1 | Message vertex `m.creationDate` window | 10 % |
| p2 | Message vertex | 1 % |
| p3 | Message vertex | 0.1 % |
| p4 | Message vertex | 0.01 % |
| p5 | LIKES edge `l.creationDate` window | 10 % |
| p6 | LIKES edge | 1 % |
| p7 | LIKES edge | 0.1 % |
| p8 | LIKES edge | 0.01 % |

The windows `[lo, hi)` are computed by the params SQL from the data (5 disjoint windows per
query, rank-based, so each holds exactly the target fraction of the filtered table up to
timestamp ties). The filtered element sits in the middle of the pattern, so a good plan
starts from it (or pushes it down) instead of filtering after the expansion. Achieved
selectivities: NOTES.md.
