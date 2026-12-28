# custom/degrees

Degree-style aggregations (grouped edge counts, zero-degree handling via OPTIONAL MATCH) and
2-hop neighbourhood counting.

| id | what it isolates |
|----|------------------|
| d1 | KNOWS degree distribution, buckets of 10, Persons without friends included |
| d2 | top 20 Messages by LIKES in-degree |
| d3 | avg / max degree per label (Post, Comment, Forum, Tag, Person), zero degrees included (UNION ALL) |
| d4 | distinct 2-hop KNOWS neighbourhood size per Person (`count(DISTINCT c)` per a), aggregated |
| d5 | top 10 Persons by in-degree (HAS_CREATOR) + out-degree (LIKES), zero degrees kept |
