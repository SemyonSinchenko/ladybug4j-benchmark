MATCH (tag:Tag {name: $tag})<-[:HAS_TAG]-(message1:Post:Comment)-[:HAS_CREATOR]->(person1:Person)
WITH person1, message1.id AS message1Id
OPTIONAL MATCH (person2:Person)-[:LIKES]->(m1:Post:Comment {id: message1Id})
OPTIONAL MATCH (person2)<-[:HAS_CREATOR]-(message2:Post:Comment)<-[like:LIKES]-(person3:Person)
RETURN
  person1.id AS `person1.id`,
  count(DISTINCT like) AS authorityScore
ORDER BY
  authorityScore DESC,
  person1.id ASC
LIMIT 100
