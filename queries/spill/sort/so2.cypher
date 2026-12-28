MATCH (a:Person)-[:KNOWS]-(:Person)<-[:HAS_CREATOR]-(p:Post)
WHERE p.content IS NOT NULL
RETURN p.content AS content, a.id AS personId, p.id AS postId
ORDER BY content, personId, postId
SKIP $skip
LIMIT 10
