MATCH (a:Person)-[k1:KNOWS]-(b:Person)-[k2:KNOWS]-(c:Person)
WHERE a.browserUsed = c.browserUsed AND a <> c
RETURN count(*) AS paths
