MATCH (person1:Person)<-[:HAS_CREATOR]-(message1:Post:Comment)-[:HAS_TAG]->(tag:Tag {name: $tagA})
WHERE date(message1.creationDate) = date($dateA)
OPTIONAL MATCH (person1)-[:KNOWS]-(person2:Person)<-[:HAS_CREATOR]-(message2:Post:Comment)-[:HAS_TAG]->(tag)
WHERE date(message2.creationDate) = date($dateA)
WITH person1, count(DISTINCT message1) AS cm, count(DISTINCT person2) AS cp2
WHERE cp2 <= $maxKnowsLimit
WITH person1, cm AS messageCountA
MATCH (person1)<-[:HAS_CREATOR]-(message1:Post:Comment)-[:HAS_TAG]->(tag:Tag {name: $tagB})
WHERE date(message1.creationDate) = date($dateB)
OPTIONAL MATCH (person1)-[:KNOWS]-(person2:Person)<-[:HAS_CREATOR]-(message2:Post:Comment)-[:HAS_TAG]->(tag)
WHERE date(message2.creationDate) = date($dateB)
WITH person1, messageCountA, count(DISTINCT message1) AS cm, count(DISTINCT person2) AS cp2
WHERE cp2 <= $maxKnowsLimit
RETURN
  person1.id AS `person1.id`,
  messageCountA,
  cm AS messageCountB
ORDER BY messageCountA + messageCountB DESC, person1.id ASC
LIMIT 20
