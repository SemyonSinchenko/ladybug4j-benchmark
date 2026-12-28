MATCH (a:Person)-[:KNOWS]-(b:Person)-[:KNOWS]-(c:Person)-[:KNOWS]-(d:Person)
WHERE a.id IN $personIds AND a <> c AND b <> d
RETURN count(*) AS paths
