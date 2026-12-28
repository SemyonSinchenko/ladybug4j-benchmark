MATCH (a:Person)-[:KNOWS]-(b:Person)-[:KNOWS]-(c:Person)-[:KNOWS]-(d:Person)-[:KNOWS]-(a)-[:KNOWS]-(c)
WHERE a.id IN $personIds AND b.id < d.id
RETURN count(*) AS rhombi
