MATCH (a:Person)-[:KNOWS]-(b:Person)-[:KNOWS]-(c:Person)
WHERE a <> c
RETURN c.lastName AS cLastName, a.lastName AS aLastName, a.id AS aId, b.id AS bId, c.id AS cId
ORDER BY cLastName, aLastName, aId, bId, cId
SKIP $skip
LIMIT 10
