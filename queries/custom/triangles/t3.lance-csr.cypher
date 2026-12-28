MATCH (p1:Person)-[:LIKES]->(m:Post:Comment)-[:HAS_CREATOR]->(p2:Person)-[:KNOWS]-(p1)
RETURN count(*) AS triangles
