MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WHERE (c.creationDate >= datetime('2011-01-01T00:00:00Z') AND c.creationDate < datetime('2011-04-01T00:00:00Z'))
   OR (c.creationDate >= datetime('2012-07-01T00:00:00Z') AND c.creationDate < datetime('2012-07-15T12:00:00Z'))
   OR (p.birthday >= date('1990-01-01') AND c.creationDate >= datetime('2012-11-01T00:00:00Z'))
RETURN count(*) AS comments, count(DISTINCT p.id) AS creators
