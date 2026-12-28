MATCH (a:Person {id: $personId})-[:KNOWS]-(b:Person)-[:KNOWS]-(c:Person)-[:KNOWS]-(d:Person)
WHERE a <> c AND b <> d
RETURN count(*) AS paths
