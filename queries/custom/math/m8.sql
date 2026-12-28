SELECT count(*) AS comments,
       sum(((((((((((0.11 * x + 0.23) * x + 0.31) * x + 0.47) * x + 0.53) * x + 0.61) * x + 0.79) * x + 0.83) * x + 0.97) * x + 1.01) * x + 1.13)) AS poly
FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[h:Comment_HAS_CREATOR_Person]->(p:Person)
    COLUMNS (c.length / 2048.0 AS x)
);
