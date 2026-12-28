MATCH (a:Person)-[:KNOWS]-(b:Person)-[:KNOWS]-(c:Person)
WHERE a.id IN $personIds AND a <> c
RETURN count(*) AS paths, count(DISTINCT c) AS reached
