SELECT isodow(cts) AS dayOfWeek, count(*) AS comments,
       sum(week(cts)) AS sumWeek, sum(isodow(pbd)) AS sumBirthDayOfWeek
FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[h:Comment_HAS_CREATOR_Person]->(p:Person)
    COLUMNS (c.creationDate AS cts, p.creationDate AS pts, p.birthday AS pbd, p.id AS pid)
)
GROUP BY ALL
ORDER BY dayOfWeek;
