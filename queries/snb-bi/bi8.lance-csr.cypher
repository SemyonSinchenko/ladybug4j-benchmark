MATCH (tag:Tag {name: $tag}), (person:Person)
OPTIONAL MATCH (person)-[:HAS_INTEREST]->(interestTag:Tag)
WHERE interestTag.id = tag.id
WITH tag, person, count(interestTag) AS interestCount
OPTIONAL MATCH (person)<-[:HAS_CREATOR]-(message:Post:Comment)-[:HAS_TAG]->(tag)
WHERE $startDate < message.creationDate
  AND message.creationDate < $endDate
WITH tag, person, interestCount, count(message) AS messageCount
WITH tag, person, 100 * interestCount + messageCount AS score
WHERE score > 0
OPTIONAL MATCH (person)-[:KNOWS]-(friend:Person)
OPTIONAL MATCH (friend)-[:HAS_INTEREST]->(friendTag:Tag)
WHERE friendTag.id = tag.id
WITH tag, person, score, friend, count(friendTag) AS friendInterestCount
OPTIONAL MATCH (friend)<-[:HAS_CREATOR]-(friendMessage:Post:Comment)-[:HAS_TAG]->(tag)
WHERE $startDate < friendMessage.creationDate
  AND friendMessage.creationDate < $endDate
WITH person, score, friend, friendInterestCount, count(friendMessage) AS friendMessageCount
WITH person, score, friend, 100 * friendInterestCount + friendMessageCount AS friendScore
RETURN
  person.id AS `person.id`,
  score,
  sum(friendScore) AS friendsScore
ORDER BY
  score + friendsScore DESC,
  person.id ASC
LIMIT 100
