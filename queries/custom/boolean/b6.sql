SELECT count(*) AS comments
FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[h:Comment_HAS_CREATOR_Person]->(p:Person)
    WHERE c.length > 40
    COLUMNS (1 AS one)
);
