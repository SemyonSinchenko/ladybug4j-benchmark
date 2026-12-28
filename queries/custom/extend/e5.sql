SELECT city, count(*) AS paths
FROM GRAPH_TABLE (g
    MATCH (f:Forum WHERE f.id = $forumId)-[hm:Forum_HAS_MEMBER_Person]->(p:Person)-[k:Person_KNOWS_Person]-(q:Person)-[li:Person_IS_LOCATED_IN_City]->(c:City)
    WHERE q.gender <> p.gender
    COLUMNS (c.name AS city)
)
GROUP BY city
ORDER BY paths DESC, city
LIMIT 10;
