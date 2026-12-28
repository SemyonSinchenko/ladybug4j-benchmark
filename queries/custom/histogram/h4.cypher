MATCH (a:Person)-[k1:KNOWS]-(b:Person)-[k2:KNOWS]-(c:Person)
WHERE k1.creationDate < k2.creationDate
RETURN count(*) AS paths
