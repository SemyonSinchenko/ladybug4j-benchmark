MATCH path = allShortestPaths((person1:Person {id: $person1Id})-[:KNOWS*]-(person2:Person {id: $person2Id}))
WITH [n IN nodes(path) | n.id] AS ids
UNWIND range(0, size(ids) - 2) AS i
WITH ids, ids[i] AS aId, ids[i + 1] AS bId
UNWIND [[aId, bId], [bId, aId]] AS pair
WITH ids, aId, bId, pair[0] AS replierId, pair[1] AS authorId
MATCH (replier:Person {id: replierId}), (author:Person {id: authorId})
OPTIONAL MATCH (replier)<-[:HAS_CREATOR]-(c1:Comment)-[:REPLY_OF]->(p:Post)-[:HAS_CREATOR]->(author)
WITH ids, aId, bId, replierId, replier, author, count(p) AS postReplies
OPTIONAL MATCH (replier)<-[:HAS_CREATOR]-(c2:Comment)-[:REPLY_OF]->(c3:Comment)-[:HAS_CREATOR]->(author)
WITH ids, aId, bId, replierId, postReplies, count(c3) AS commentReplies
WITH ids, sum(postReplies * 1.0 + commentReplies * 0.5) AS pathWeight
RETURN
    ids AS personIdsInPath,
    pathWeight
ORDER BY pathWeight DESC
