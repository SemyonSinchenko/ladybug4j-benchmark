// Q16. Fake news detection
// ladybug override: no CALL { } subqueries and no maps of results; the per-letter subquery
// (A, B) is written out twice and joined on person1, which is what
// "collect per person1 WHERE size(results) = 2" computes.
MATCH (person1:Person)<-[:HAS_CREATOR]-(message1:Post:Comment)-[:HAS_TAG]->(tag:Tag {name: $tagA})
WHERE CAST(message1.creationDate AS DATE) = CAST($dateA AS DATE)
OPTIONAL MATCH (person1)-[:KNOWS]-(person2:Person)<-[:HAS_CREATOR]-(message2:Post:Comment)-[:HAS_TAG]->(tag)
WHERE CAST(message2.creationDate AS DATE) = CAST($dateA AS DATE)
WITH person1, count(DISTINCT message1) AS cm, count(DISTINCT person2) AS cp2
WHERE cp2 <= $maxKnowsLimit
WITH person1, cm AS messageCountA
MATCH (person1)<-[:HAS_CREATOR]-(message1:Post:Comment)-[:HAS_TAG]->(tag:Tag {name: $tagB})
WHERE CAST(message1.creationDate AS DATE) = CAST($dateB AS DATE)
OPTIONAL MATCH (person1)-[:KNOWS]-(person2:Person)<-[:HAS_CREATOR]-(message2:Post:Comment)-[:HAS_TAG]->(tag)
WHERE CAST(message2.creationDate AS DATE) = CAST($dateB AS DATE)
WITH person1, messageCountA, count(DISTINCT message1) AS cm, count(DISTINCT person2) AS cp2
WHERE cp2 <= $maxKnowsLimit
RETURN
  person1.id AS `person1.id`,
  messageCountA,
  cm AS messageCountB
ORDER BY messageCountA + messageCountB DESC, person1.id ASC
LIMIT 20
