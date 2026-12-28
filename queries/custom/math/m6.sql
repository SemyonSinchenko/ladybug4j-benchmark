SELECT count(*) AS chains
FROM GRAPH_TABLE (g
    MATCH (a:Account)-[t1:Account_TRANSFER_Account]->(b:Account)-[t2:Account_TRANSFER_Account]->(c:Account)
    WHERE a.id <> b.id AND b.id <> c.id
    COLUMNS (CAST(t1.amount AS DECIMAL(18,2)) AS x, CAST(t2.amount AS DECIMAL(18,2)) AS y)
)
WHERE y <= x AND y >= x * CAST(0.80 AS DECIMAL(4,2));
