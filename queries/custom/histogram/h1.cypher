MATCH (a:Person)-[k1:KNOWS]-(b:Person)-[k2:KNOWS]-(c:Person)
WHERE a.gender = 'male' AND c.gender = 'female'
RETURN count(*) AS paths
