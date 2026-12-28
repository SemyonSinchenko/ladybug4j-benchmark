MATCH (a:Person)-[:KNOWS]-(b:Person)-[:KNOWS]-(c:Person)-[:KNOWS]-(a)
WHERE b.id < c.id
RETURN a.id AS personId, count(*) AS triangles
ORDER BY triangles DESC, personId
LIMIT 10
