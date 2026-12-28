MATCH (f:Forum {id: $forumId})-[:HAS_MEMBER]->(p:Person)-[:KNOWS]-(q:Person)-[:IS_LOCATED_IN]->(c:City)
WHERE q.gender <> p.gender
RETURN c.name AS city, count(*) AS paths
ORDER BY paths DESC, city
LIMIT 10
