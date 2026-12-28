MATCH (f:Person)-[:KNOWS]-(p:Person)-[l:LIKES]->(m:Message)-[:HAS_CREATOR]->(c:Person)
WHERE l.creationDate >= $lo AND l.creationDate < $hi
RETURN count(*) AS paths
