SELECT count(*) AS paths
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k1:Person_KNOWS_Person]-(b:Person)-[k2:Person_KNOWS_Person]-(c:Person)-[k3:Person_KNOWS_Person]-(d:Person)
    WHERE list_contains($personIds, a.id) AND a.id <> c.id AND b.id <> d.id
    COLUMNS (1 AS one)
);
