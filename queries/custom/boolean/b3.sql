SELECT count(*) AS paths, count(DISTINCT cid) AS companies
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k:Person_KNOWS_Person]-(b:Person)-[w:Person_WORK_AT_Company]->(c:Company)
    WHERE (k.creationDate < $since AND NOT (w.workFrom < 2005 OR a.gender = b.gender))
       OR (k.creationDate >= $since
           AND (w.workFrom IN (2001, 2003, 2005, 2007, 2009) OR NOT (a.browserUsed = b.browserUsed))
           AND NOT (b.creationDate >= $since AND w.workFrom > 2008))
    COLUMNS (c.id AS cid)
);
