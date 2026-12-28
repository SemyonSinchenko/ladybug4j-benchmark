SELECT count(*) AS triangles
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k1:Person_KNOWS_Person]-(b:Person)-[k2:Person_KNOWS_Person]-(c:Person)-[k3:Person_KNOWS_Person]-(a:Person)
    WHERE a.id < b.id AND b.id < c.id
    COLUMNS (1 AS one)
);
