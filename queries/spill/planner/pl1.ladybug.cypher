MATCH (p:Person)
OPTIONAL MATCH (p)-[:KNOWS]-(:Person)<-[:HAS_CREATOR]-(m:Post:Comment)
WITH p, count(m) AS n
RETURN CASE WHEN n = 0 THEN 0
            WHEN n < 10 THEN 1
            WHEN n < 100 THEN 2
            WHEN n < 1000 THEN 3
            WHEN n < 10000 THEN 4
            WHEN n < 100000 THEN 5
            ELSE 6 END AS bucket,
       count(*) AS persons, sum(n) AS messages, max(n) AS maxMessages
ORDER BY bucket
