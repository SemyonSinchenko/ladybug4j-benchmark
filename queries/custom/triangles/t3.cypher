MATCH (p1:Person)-[:LIKES]->(m:Message)-[:HAS_CREATOR]->(p2:Person)-[:KNOWS]-(p1)
RETURN count(*) AS triangles
