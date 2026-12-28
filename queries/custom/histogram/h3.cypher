MATCH (a:Person)-[k1:KNOWS]-(b:Person)-[k2:KNOWS]-(c:Person)
WHERE a.birthday < c.birthday
RETURN count(*) AS paths
