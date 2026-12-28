MATCH (a:Person)-[:KNOWS]-(b:Person)<-[:HAS_CREATOR]-(c:Comment)
WHERE c.content STARTS WITH 'About '
  AND (c.content CONTAINS ' of ' OR c.content ENDS WITH '.')
  AND any(e IN a.email WHERE e ENDS WITH '@gmail.com')
RETURN count(*) AS paths, count(DISTINCT c) AS comments
