MATCH (a:Account)-[t1:TRANSFER]->(b:Account)-[t2:TRANSFER]->(c:Account)
WHERE a.id <> b.id AND b.id <> c.id
WITH CAST(t1.amount AS DECIMAL(18,2)) AS x, CAST(t2.amount AS DECIMAL(18,2)) AS y
WHERE y <= x AND y >= x * CAST(0.80 AS DECIMAL(4,2))
RETURN count(*) AS chains
