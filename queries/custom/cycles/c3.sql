SELECT count(*) AS cliques
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k1:Person_KNOWS_Person]-(b:Person)-[k2:Person_KNOWS_Person]-(c:Person)-[k3:Person_KNOWS_Person]-(a:Person)-[k4:Person_KNOWS_Person]-(d:Person)-[k5:Person_KNOWS_Person]-(b:Person),
          (c:Person)-[k6:Person_KNOWS_Person]-(d:Person)
    WHERE list_contains($personIds, a.id) AND b.id < c.id AND c.id < d.id
    COLUMNS (1 AS one)
);
