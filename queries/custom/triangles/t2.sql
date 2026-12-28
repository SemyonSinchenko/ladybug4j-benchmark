SELECT personId, count(*) AS triangles
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k1:Person_KNOWS_Person]-(b:Person)-[k2:Person_KNOWS_Person]-(c:Person)-[k3:Person_KNOWS_Person]-(a:Person)
    WHERE b.id < c.id
    COLUMNS (a.id AS personId)
)
GROUP BY personId
ORDER BY triangles DESC, personId
LIMIT 10;
