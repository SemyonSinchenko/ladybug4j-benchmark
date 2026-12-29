SELECT count(*) AS comments,
       count(CASE WHEN cts + INTERVAL 7 DAY < pts + INTERVAL 365 DAY THEN 1 END) AS firstYear,
       count(CASE WHEN cts - (INTERVAL 30 DAY + INTERVAL 6 HOUR) > TIMESTAMP '2012-06-30 00:00:00' THEN 1 END) AS lateDue
FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[h:Comment_HAS_CREATOR_Person]->(p:Person)
    COLUMNS (c.creationDate AS cts, p.creationDate AS pts, p.birthday AS pbd, p.id AS pid)
)
WHERE cts - INTERVAL 12 HOUR >= pts + INTERVAL 90 DAY;
