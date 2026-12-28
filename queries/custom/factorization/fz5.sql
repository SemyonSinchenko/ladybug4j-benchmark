SELECT aid AS personId, count(*) AS paths
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k1:Person_KNOWS_Person]-(b:Person)-[k2:Person_KNOWS_Person]-(c:Person)
    WHERE a.id <> c.id
    COLUMNS (a.id AS aid)
)
GROUP BY aid
ORDER BY paths DESC, personId
LIMIT 10;
