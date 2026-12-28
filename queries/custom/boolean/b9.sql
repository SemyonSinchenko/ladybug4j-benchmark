SELECT count(*) AS comments,
       count(CASE WHEN (len > 10 AND cid % 2 = 0) OR (pgender = 'female' AND NOT (cbrowser = pbrowser)) THEN 1 END) AS k1,
       count(CASE WHEN NOT (cid % 3 = 0 OR (len % 4 = 1 AND pid % 5 < 2)) AND cdate > pdate THEN 1 END) AS k2,
       count(CASE WHEN (cbrowser = 'Chrome' OR cbrowser = 'Firefox') AND NOT (pbrowser = cbrowser AND len < 50) THEN 1 END) AS k3,
       count(CASE WHEN NOT ((cid % 7 < 3 AND pid % 7 > 3) OR (len % 6 = 0 AND pgender = 'male')) OR len > 150 THEN 1 END) AS k4,
       count(CASE WHEN ((cid % 11 > 4 AND pid % 11 > 4) OR (cid % 11 <= 4 AND pid % 11 <= 4)) AND (len > 5 OR NOT (cdate > pdate)) THEN 1 END) AS k5,
       count(CASE WHEN NOT (NOT (cid % 13 < 6) OR NOT (pbrowser <> 'Opera' AND len % 3 <> 2)) THEN 1 END) AS k6
FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[h:Comment_HAS_CREATOR_Person]->(p:Person)
    COLUMNS (c.id AS cid, c.length AS len, c.browserUsed AS cbrowser, c.creationDate AS cdate,
             p.id AS pid, p.gender AS pgender, p.browserUsed AS pbrowser, p.creationDate AS pdate)
);
