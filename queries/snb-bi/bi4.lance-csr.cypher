MATCH (country:Country)<-[:IS_PART_OF]-(:City)<-[:IS_LOCATED_IN]-(person:Person)<-[:HAS_MEMBER]-(forum:Forum)
WHERE forum.creationDate > $date
WITH country, forum, count(person) AS numberOfMembers
WITH forum, max(numberOfMembers) AS maxNumberOfMembers
ORDER BY maxNumberOfMembers DESC, forum.id ASC
LIMIT 100
WITH collect(forum.id) AS topForums
UNWIND topForums AS topforumid
MATCH (topForum:Forum {id: topforumid})-[:HAS_MEMBER]->(person:Person)
WITH DISTINCT topForums, person
OPTIONAL MATCH (topForum1:Forum)-[:CONTAINER_OF]->(post:Post)<-[:REPLY_OF*0..20]-(message:Post:Comment)-[:HAS_CREATOR]->(person)
WHERE topForum1.id IN topForums
RETURN
  person.id AS personId,
  person.firstName AS personFirstName,
  person.lastName AS personLastName,
  person.creationDate AS personCreationDate,
  count(DISTINCT message) AS messageCount
ORDER BY
  messageCount DESC,
  person.id ASC
LIMIT 100
