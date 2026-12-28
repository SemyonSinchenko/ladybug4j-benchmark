MATCH (person1:Person {id: $person1Id})-[path:KNOWS* ALL SHORTEST 1..30]-(person2:Person {id: $person2Id})
WITH list_concat(list_concat([person1.id], properties(nodes(path), 'id')), [person2.id]) AS personIdsInPath
UNWIND range(1, size(personIdsInPath) - 1) AS i
WITH personIdsInPath, personIdsInPath[i] AS aId, personIdsInPath[i + 1] AS bId
UNWIND [[aId, bId], [bId, aId]] AS pair
WITH personIdsInPath, pair[1] AS replierId, pair[2] AS authorId
MATCH (replier:Person), (author:Person)
WHERE replier.id = replierId AND author.id = authorId
OPTIONAL MATCH (replier)<-[:HAS_CREATOR]-(:Comment)-[:REPLY_OF]->(m:Post:Comment)-[:HAS_CREATOR]->(author)
WITH personIdsInPath,
     sum(CASE WHEN m IS NULL THEN 0.0 WHEN label(m) = 'Post' THEN 1.0 ELSE 0.5 END) AS pathWeight
RETURN
    personIdsInPath,
    pathWeight
ORDER BY pathWeight DESC
