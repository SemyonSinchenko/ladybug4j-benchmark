MATCH (a:Person)-[:LIKES]->(:Message)<-[:LIKES]-(c:Person)
WHERE a <> c
WITH a, c, count(*) AS coLikes
RETURN count(*) AS pairs, sum(coLikes) AS coLikes, max(coLikes) AS maxCoLikes,
       sum(CASE WHEN coLikes = 1 THEN 1 ELSE 0 END) AS singles
