MATCH (a:Person)-[:KNOWS]-(:Person)<-[:HAS_CREATOR]-(:Post:Comment)-[:HAS_TAG]->(t:Tag)
WITH a, t, count(*) AS n
RETURN count(*) AS groups, sum(n) AS paths, max(n) AS maxPaths,
       sum(CASE WHEN n = 1 THEN 1 ELSE 0 END) AS singles
