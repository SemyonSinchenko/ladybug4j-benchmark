MATCH (p:Person {id: $personId})<-[:HAS_MEMBER]-(f:Forum)-[:HAS_MEMBER]->(o:Person)
WHERE o <> p
RETURN count(*) AS paths, count(DISTINCT o) AS coMembers
