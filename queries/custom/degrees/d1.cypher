MATCH (p:Person)
OPTIONAL MATCH (p)-[:KNOWS]-(f:Person)
WITH p, count(f) AS degree
RETURN degree / 10 AS bucket, count(*) AS persons
ORDER BY bucket
