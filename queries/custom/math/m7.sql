SELECT count(*) AS comments, sum(len * 0.5) AS half
FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[h:Comment_HAS_CREATOR_Person]->(p:Person)
    COLUMNS (c.length AS len)
);
