SELECT count(*) AS paths, count(DISTINCT cid) AS reached
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k1:Person_KNOWS_Person]-(b:Person)-[k2:Person_KNOWS_Person]-(c:Person)
    WHERE list_contains($personIds, a.id) AND a.id <> c.id
    COLUMNS (c.id AS cid)
);
