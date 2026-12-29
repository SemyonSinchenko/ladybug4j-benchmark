SELECT date_trunc('month', cts) AS month, count(*) AS comments,
       count(DISTINCT date_trunc('week', cts)) AS weeks,
       count(DISTINCT date_trunc('month', pbd)) AS birthMonths
FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[h:Comment_HAS_CREATOR_Person]->(p:Person)
    COLUMNS (c.creationDate AS cts, p.creationDate AS pts, p.birthday AS pbd, p.id AS pid)
)
GROUP BY ALL
ORDER BY month;
