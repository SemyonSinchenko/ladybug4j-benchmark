// NeuG 0.4.1 has no coalesce(): coalesce(a, b) is written as CASE WHEN a IS NULL THEN b ELSE a END
// Q9. Recent messages by friends or friends of friends
/*
:params { personId: 4398046511268, maxDate: 1289908800000 }
*/
MATCH (root:Person {id: $personId })-[:KNOWS*1..2]-(friend:Person)
WHERE NOT friend = root
WITH collect(distinct friend) as friends
UNWIND friends as friend
    MATCH (friend)<-[:HAS_CREATOR]-(message:Post:Comment)
    WHERE message.creationDate < $maxDate
RETURN
    friend.id AS personId,
    friend.firstName AS personFirstName,
    friend.lastName AS personLastName,
    message.id AS commentOrPostId,
    CASE WHEN message.content IS NULL THEN message.imageFile ELSE message.content END AS commentOrPostContent,
    message.creationDate AS commentOrPostCreationDate
ORDER BY
    commentOrPostCreationDate DESC,
    message.id ASC
LIMIT 20
