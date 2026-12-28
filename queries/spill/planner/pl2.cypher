MATCH (a:Person)
OPTIONAL MATCH (a)-[:KNOWS]-(:Person)-[:KNOWS]-(c:Person)
WHERE a <> c
WITH a, count(c) AS paths
RETURN count(*) AS persons, sum(CASE WHEN paths = 0 THEN 1 ELSE 0 END) AS isolated,
       sum(paths) AS totalPaths, max(paths) AS maxPaths
