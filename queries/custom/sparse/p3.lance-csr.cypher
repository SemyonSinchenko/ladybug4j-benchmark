MATCH (f:Person)-[:KNOWS]-(p:Person)-[l:LIKES]->(m:Post:Comment)-[:HAS_CREATOR]->(c:Person)
WHERE m.creationDate >= $lo AND m.creationDate < $hi
RETURN count(*) AS paths
