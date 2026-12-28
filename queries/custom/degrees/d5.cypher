MATCH (p:Person)
OPTIONAL MATCH (p)<-[:HAS_CREATOR]-(m:Message)
WITH p, count(m) AS created
OPTIONAL MATCH (p)-[:LIKES]->(l:Message)
WITH p, created, count(l) AS liked
RETURN p.id AS personId, created, liked
ORDER BY created + liked DESC, personId
LIMIT 10
