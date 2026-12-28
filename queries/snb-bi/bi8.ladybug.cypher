// Q8. Central Person for a Tag
/*
:params { tag: 'Che_Guevara', startDate: datetime('2011-07-20'), endDate: datetime('2011-07-25') }
*/
MATCH (tag:Tag {name: $tag})
// score
OPTIONAL MATCH (tag)<-[interest:HAS_INTEREST]-(person:Person)
WITH tag, collect(person.id) AS interestedPersons
OPTIONAL MATCH (tag)<-[:HAS_TAG]-(message:Post:Comment)-[:HAS_CREATOR]->(person:Person)
         WHERE $startDate < message.creationDate
           AND message.creationDate < $endDate
WITH tag, interestedPersons, interestedPersons + collect(person.id) AS persons
// ladybug cannot use an unwound list element as a node: carry ids and re-match the nodes;
// score and friendScore are computed in one projection after the OPTIONAL MATCH
// (ladybug fails on a WITH between this MATCH and the OPTIONAL MATCH)
UNWIND persons AS personId
WITH DISTINCT tag.id AS tagId, personId
MATCH (tag:Tag {id: tagId}), (person:Person {id: personId})
OPTIONAL MATCH (person)-[:KNOWS]-(friend:Person)
WITH
  person,
  100 * COUNT { MATCH (tag)<-[interest:HAS_INTEREST]-(person) } + COUNT { MATCH (tag)<-[:HAS_TAG]-(message:Post:Comment)-[:HAS_CREATOR]->(person) WHERE $startDate < message.creationDate AND message.creationDate < $endDate }
  AS score,
  100 * COUNT { MATCH (tag)<-[interest:HAS_INTEREST]-(friend) } + COUNT { MATCH (tag)<-[:HAS_TAG]-(message:Post:Comment)-[:HAS_CREATOR]->(friend) WHERE $startDate < message.creationDate AND message.creationDate < $endDate }
  AS friendScore
RETURN
  person.id AS `person.id`,
  score,
  sum(friendScore) AS friendsScore
ORDER BY
  score + friendsScore DESC,
  person.id ASC
LIMIT 100
