// Q10. Experts in social circle
// Requires the Neo4j APOC library
// [lb4j edit] APOC is not installed: the two apoc.path.subgraphNodes calls (set
// difference of persons within maxPathDistance and within minPathDistance-1 KNOWS hops)
// are replaced by the equivalent shortest-distance filter. The search is capped at 4 hops
// (Cypher quantifiers cannot take parameters); all official bindings use min 3 / max 4.
/*
:params {
    personId: 30786325588624,
    country: 'China',
    tagClass: 'MusicalArtist',
    minPathDistance: 3,
    maxPathDistance: 4
}
*/
MATCH (startPerson:Person {id: $personId})
MATCH p = (startPerson)-[:KNOWS* SHORTEST 1..4]-(expertCandidatePerson:Person)
WHERE expertCandidatePerson <> startPerson
WITH expertCandidatePerson, length(p) AS distance
WHERE $minPathDistance <= distance AND distance <= $maxPathDistance
MATCH
  (expertCandidatePerson)-[:IS_LOCATED_IN]->(:City)-[:IS_PART_OF]->(:Country {name: $country}),
  (expertCandidatePerson)<-[:HAS_CREATOR]-(message:Post:Comment)-[:HAS_TAG]->(:Tag)-[:HAS_TYPE]->
  (:TagClass {name: $tagClass})
MATCH
  (message)-[:HAS_TAG]->(tag:Tag)
RETURN
  expertCandidatePerson.id AS `expertCandidatePerson.id`,
  tag.name AS `tag.name`,
  count(DISTINCT message) AS messageCount
ORDER BY
  messageCount DESC,
  tag.name ASC,
  expertCandidatePerson.id ASC
LIMIT 100
