MATCH (tag:Tag)-[:HAS_TYPE|IS_SUBCLASS_OF*0..]->(baseTagClass:TagClass)
WHERE tag.name = $tagClassName OR baseTagClass.name = $tagClassName
WITH collect(tag.id) as tags
MATCH (:Person {id: $personId })-[:KNOWS]-(friend:Person)<-[:HAS_CREATOR]-(comment:Comment)-[:REPLY_OF]->(:Post)-[:HAS_TAG]->(tag:Tag)
WHERE tag.id in tags
WITH
    friend,
    collect(DISTINCT tag.name) AS names,
    count(DISTINCT comment) AS replyCount
ORDER BY
    replyCount DESC,
    toInteger(friend.id) ASC
LIMIT 20
UNWIND names AS tn
WITH friend, replyCount, tn
ORDER BY tn
WITH friend, replyCount, collect(tn) AS tagNames
RETURN
    friend.id AS personId,
    friend.firstName AS personFirstName,
    friend.lastName AS personLastName,
    tagNames,
    replyCount
ORDER BY
    replyCount DESC,
    toInteger(personId) ASC
