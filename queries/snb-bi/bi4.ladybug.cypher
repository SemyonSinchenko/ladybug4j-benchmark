// Q4. Top message creators in a country
// ladybug override: no CALL { ... UNION ALL ... } subqueries. Rewritten with identical results:
// top forums = top 100 by (max member count over countries DESC, forum.id ASC); every member of
// a top forum is returned with the number of distinct messages it created in the threads of
// top forums (0 if none), which is what the UNION ALL + sum() of the original computes.
MATCH (country:Country)<-[:IS_PART_OF]-(:City)<-[:IS_LOCATED_IN]-(person:Person)<-[:HAS_MEMBER]-(forum:Forum)
WHERE forum.creationDate > $date
WITH country, forum, count(person) AS numberOfMembers
WITH forum, max(numberOfMembers) AS maxNumberOfMembers
ORDER BY maxNumberOfMembers DESC, forum.id ASC
LIMIT 100
WITH collect(forum.id) AS topForums
UNWIND topForums AS topForumId
MATCH (topForum:Forum {id: topForumId})-[:HAS_MEMBER]->(person:Person)
WITH DISTINCT topForums, person
OPTIONAL MATCH (topForum1:Forum)-[:CONTAINER_OF]->(post:Post)<-[:REPLY_OF*0..30]-(message:Post:Comment)-[:HAS_CREATOR]->(person)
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
