SELECT bid AS personId, count(*) AS paths
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k1:Person_KNOWS_Person]-(b:Person)-[k2:Person_KNOWS_Person]-(c:Person)
    WHERE a.id <> c.id
    COLUMNS (b.id AS bid)
)
GROUP BY bid
ORDER BY paths DESC, personId
LIMIT 10;
