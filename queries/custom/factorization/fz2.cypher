MATCH (a:Person {id: $personId})-[:KNOWS]-(b:Person)-[:KNOWS]-(c:Person)-[:KNOWS]-(d:Person)-[:KNOWS]-(e:Person)
WHERE a <> c AND b <> d AND c <> e AND NOT (a = d AND b = e)
RETURN count(*) AS paths
