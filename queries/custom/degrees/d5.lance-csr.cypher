MATCH (p:Person)
OPTIONAL MATCH (p)<-[:HAS_CREATOR]-(m:Post:Comment)
WITH p, count(m) AS created
OPTIONAL MATCH (p)-[:LIKES]->(l:Post:Comment)
WITH p, created, count(l) AS liked
RETURN p.id AS personId, created, liked
ORDER BY created + liked DESC, personId
LIMIT 10
