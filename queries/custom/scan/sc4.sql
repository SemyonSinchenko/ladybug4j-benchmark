SELECT count(*) AS comments, min(cts) AS minCts, max(cts) AS maxCts,
       min(pts) AS minPts, max(pts) AS maxPts, min(pbd) AS minBirthday, max(pbd) AS maxBirthday
FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[h:Comment_HAS_CREATOR_Person]->(p:Person)
    COLUMNS (c.creationDate AS cts, p.creationDate AS pts, p.birthday AS pbd)
);
