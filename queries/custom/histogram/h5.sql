SELECT count(*) AS paths
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k1:Person_KNOWS_Person]-(b:Person)-[k2:Person_KNOWS_Person]-(c:Person)
    WHERE a.birthday < b.birthday AND b.birthday < c.birthday
    COLUMNS (1 AS one)
);
