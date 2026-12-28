MATCH (a:Person)-[:KNOWS]-(b:Person)-[:KNOWS]-(c:Person)-[:KNOWS]-(d:Person)-[:KNOWS]-(a)
WHERE a.id IN $personIds AND a <> c AND b.id < d.id
RETURN count(*) AS cycles
