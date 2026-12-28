SELECT count(*) AS paths
FROM GRAPH_TABLE (g
    MATCH (a:Person WHERE a.id = $personId)-[k1:Person_KNOWS_Person]-(b:Person)-[k2:Person_KNOWS_Person]-(c:Person)-[k3:Person_KNOWS_Person]-(d:Person)-[k4:Person_KNOWS_Person]-(e:Person)
    WHERE a.id <> c.id AND b.id <> d.id AND c.id <> e.id AND NOT (a.id = d.id AND b.id = e.id)
    COLUMNS (1 AS one)
);
