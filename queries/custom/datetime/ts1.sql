SELECT year(cts) AS year, month(cts) AS month, count(*) AS comments,
       sum(day(cts)) AS sumDay, sum(hour(cts)) AS sumHour, sum(minute(cts)) AS sumMinute
FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[h:Comment_HAS_CREATOR_Person]->(p:Person)
    COLUMNS (c.creationDate AS cts, p.creationDate AS pts, p.birthday AS pbd, p.id AS pid)
)
GROUP BY ALL
ORDER BY year, month;
