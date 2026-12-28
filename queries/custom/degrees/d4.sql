WITH n AS (
    SELECT aid, count(DISTINCT cid) AS n2
    FROM GRAPH_TABLE (g
        MATCH (a:Person)-[k1:Person_KNOWS_Person]-(b:Person)-[k2:Person_KNOWS_Person]-(c:Person)
        WHERE a.id <> c.id
        COLUMNS (a.id AS aid, c.id AS cid)
    )
    GROUP BY aid
)
SELECT count(*) AS persons, sum(n2) AS totalN2, max(n2) AS maxN2 FROM n;
