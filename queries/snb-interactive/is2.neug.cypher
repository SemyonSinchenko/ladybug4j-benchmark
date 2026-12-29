// NeuG 0.4.1 has no coalesce(): coalesce(a, b) is written as CASE WHEN a IS NULL THEN b ELSE a END
// IS2. Recent messages of a person
/*
:params { personId: 10995116277795 }
*/
MATCH (:Person {id: $personId})<-[:HAS_CREATOR]-(message)
WITH
 message,
 message.id AS messageId,
 message.creationDate AS messageCreationDate
ORDER BY messageCreationDate DESC, messageId ASC
LIMIT 10
MATCH (message)-[:REPLY_OF*0..]->(post:Post),
      (post)-[:HAS_CREATOR]->(person)
RETURN
 messageId,
 CASE WHEN message.imageFile IS NULL THEN message.content ELSE message.imageFile END AS messageContent,
 messageCreationDate,
 post.id AS postId,
 person.id AS personId,
 person.firstName AS personFirstName,
 person.lastName AS personLastName
ORDER BY messageCreationDate DESC, messageId ASC
