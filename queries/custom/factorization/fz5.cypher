MATCH (a:Person)-[:KNOWS]-(b:Person)-[:KNOWS]-(c:Person)
WHERE a <> c
RETURN a.id AS personId, count(*) AS paths
ORDER BY paths DESC, personId
LIMIT 10
