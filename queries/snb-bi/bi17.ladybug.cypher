// Q17. Information propagation analysis
// ladybug override: no undirected `<-[]->` syntax (HAS_MEMBER is Forum->Person) and no
// relationship-isomorphic matching. The only isomorphism constraint of the original that
// is not already implied by forum1 <> forum2 (different threads) is that the two HAS_MEMBER
// edges differ, i.e. person2 <> person3; it is written out explicitly.
MATCH
  (tag:Tag {name: $tag}),
  (person1:Person)<-[:HAS_CREATOR]-(message1:Post:Comment)-[:REPLY_OF*0..30]->(post1:Post)<-[:CONTAINER_OF]-(forum1:Forum),
  (message1)-[:HAS_TAG]->(tag),
  (forum1)-[:HAS_MEMBER]->(person2:Person)<-[:HAS_CREATOR]-(comment:Comment)-[:HAS_TAG]->(tag),
  (forum1)-[:HAS_MEMBER]->(person3:Person)<-[:HAS_CREATOR]-(message2:Post:Comment),
  (comment)-[:REPLY_OF]->(message2)-[:REPLY_OF*0..30]->(post2:Post)<-[:CONTAINER_OF]-(forum2:Forum),
  (message2)-[:HAS_TAG]->(tag)
WHERE person2 <> person3
  AND forum1 <> forum2
  AND message2.creationDate > message1.creationDate + to_hours($delta)
  AND NOT (forum2)-[:HAS_MEMBER]->(person1)
RETURN person1.id AS `person1.id`, count(DISTINCT message2) AS messageCount
ORDER BY messageCount DESC, person1.id ASC
LIMIT 10
