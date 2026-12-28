# custom/triangles

Pure cyclic patterns (worst-case-optimal joins / intersection-based expansion vs. binary joins).

| id | what it isolates |
|----|------------------|
| t1 | undirected KNOWS triangle count, each triangle once (`a.id < b.id < c.id`) |
| t2 | per-Person KNOWS triangle count (local triangles), top 10 |
| t3 | directed / labelled: Person LIKES a Message created by a Person they KNOW |
| t4 | labelled: two Persons who KNOW each other and share an interest Tag |
| t5 | labelled: Comment REPLY_OF a Message that carries one of the Comment's Tags |
