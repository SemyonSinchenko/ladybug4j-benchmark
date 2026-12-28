MATCH (tag:Tag {name: $tag})<-[:HAS_TAG]-(message:Post:Comment)-[:HAS_CREATOR]->(person:Person)
WITH person, message.id AS messageId
OPTIONAL MATCH (:Person)-[likes:LIKES]->(m1:Post:Comment {id: messageId})
WITH person, messageId, count(likes) AS likeCount
OPTIONAL MATCH (reply:Comment)-[:REPLY_OF]->(m2:Post:Comment {id: messageId})
WITH person, messageId, likeCount, count(reply) AS replyCount
WITH person, count(messageId) AS messageCount, sum(likeCount) AS likeCount, sum(replyCount) AS replyCount
RETURN
  person.id AS `person.id`,
  replyCount,
  likeCount,
  messageCount,
  1*messageCount + 2*replyCount + 10*likeCount AS score
ORDER BY
  score DESC,
  person.id ASC
LIMIT 100
