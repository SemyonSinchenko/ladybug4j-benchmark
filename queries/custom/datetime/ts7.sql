SELECT count(*) AS comments, count(DISTINCT pid) AS creators
FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[h:Comment_HAS_CREATOR_Person]->(p:Person)
    COLUMNS (c.creationDate AS cts, p.creationDate AS pts, p.birthday AS pbd, p.id AS pid)
)
WHERE (cts >= TIMESTAMP '2011-01-01 00:00:00' AND cts < TIMESTAMP '2011-04-01 00:00:00')
   OR (cts >= TIMESTAMP '2012-07-01 00:00:00' AND cts < TIMESTAMP '2012-07-15 12:00:00')
   OR (pbd >= DATE '1990-01-01' AND cts >= TIMESTAMP '2012-11-01 00:00:00');
