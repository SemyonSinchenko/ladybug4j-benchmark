SELECT count(*) AS paths
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[h1:Person_HAS_INTEREST_Tag]->(t:Tag)<-[h2:Person_HAS_INTEREST_Tag]-(c:Person)
    WHERE a.id <> c.id
    COLUMNS (1 AS one)
);
