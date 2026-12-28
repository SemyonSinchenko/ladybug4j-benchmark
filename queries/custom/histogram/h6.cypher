MATCH (a:Person)-[:KNOWS]-(b:Person)<-[:HAS_MODERATOR]-(f:Forum)
WHERE a.creationDate < f.creationDate
RETURN count(*) AS paths
