MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WHERE (c.creationDate >= timestamp('2011-01-01 00:00:00') AND c.creationDate < timestamp('2011-04-01 00:00:00'))
   OR (c.creationDate >= timestamp('2012-07-01 00:00:00') AND c.creationDate < timestamp('2012-07-15 12:00:00'))
   OR (p.birthday >= date('1990-01-01') AND c.creationDate >= timestamp('2012-11-01 00:00:00'))
RETURN count(*) AS comments, count(DISTINCT p.id) AS creators
