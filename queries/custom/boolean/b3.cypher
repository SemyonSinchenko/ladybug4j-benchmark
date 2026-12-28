MATCH (a:Person)-[k:KNOWS]-(b:Person)-[w:WORK_AT]->(c:Company)
WHERE (k.creationDate < $since AND NOT (w.workFrom < 2005 OR a.gender = b.gender))
   OR (k.creationDate >= $since
       AND (w.workFrom IN [2001, 2003, 2005, 2007, 2009] OR NOT (a.browserUsed = b.browserUsed))
       AND NOT (b.creationDate >= $since AND w.workFrom > 2008))
RETURN count(*) AS paths, count(DISTINCT c) AS companies
