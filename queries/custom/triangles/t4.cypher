MATCH (a:Person)-[:KNOWS]-(b:Person)-[:HAS_INTEREST]->(t:Tag)<-[:HAS_INTEREST]-(a)
WHERE a.id < b.id
RETURN count(*) AS triangles
