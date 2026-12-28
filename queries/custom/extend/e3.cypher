MATCH (p:Person {id: $personId})-[k:KNOWS]-(f:Person)<-[:HAS_CREATOR]-(m:Post)-[:HAS_TAG]->(t:Tag)
WHERE k.creationDate < $knownBefore
RETURN t.name AS tag, count(*) AS posts
ORDER BY posts DESC, tag
LIMIT 10
