SELECT count(*) AS comments, sum(len) AS sumLength
FROM GRAPH_TABLE (g
    MATCH (c:Comment)
    COLUMNS (c.length AS len)
);
