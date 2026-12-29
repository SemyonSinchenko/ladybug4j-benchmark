// NeuG 0.4.1 has no coalesce(): coalesce(a, b) is written as CASE WHEN a IS NULL THEN b ELSE a END
// Q2. Recent messages by your friends
/*
:params { personId: 10995116278009, maxDate: 1287230400000 }
*/
MATCH (:Person {id: $personId })-[:KNOWS]-(friend:Person)<-[:HAS_CREATOR]-(message:Post:Comment)
    WHERE message.creationDate < $maxDate
    RETURN
        friend.id AS personId,
        friend.firstName AS personFirstName,
        friend.lastName AS personLastName,
        message.id AS postOrCommentId,
        CASE WHEN message.content IS NULL THEN message.imageFile ELSE message.content END AS postOrCommentContent,
        message.creationDate AS postOrCommentCreationDate
    ORDER BY
        postOrCommentCreationDate DESC,
        postOrCommentId ASC
    LIMIT 20
