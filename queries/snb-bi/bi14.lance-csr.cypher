MATCH (country1:Country {name: $country1})<-[:IS_PART_OF]-(city1:City)<-[:IS_LOCATED_IN]-(person1:Person)
MATCH (country2:Country {name: $country2})<-[:IS_PART_OF]-(city2:City)<-[:IS_LOCATED_IN]-(person2:Person)
MATCH (person1)-[:KNOWS]-(person2)
WITH person1, person2, city1, 0 AS score
OPTIONAL MATCH (person1)<-[:HAS_CREATOR]-(c:Comment)-[:REPLY_OF]->(:Post:Comment)-[:HAS_CREATOR]->(person2)
WITH DISTINCT person1, person2, city1, score + (CASE WHEN c IS NULL THEN 0 ELSE  4 END) AS score
OPTIONAL MATCH (person1)<-[:HAS_CREATOR]-(m:Post:Comment)<-[:REPLY_OF]-(:Comment)-[:HAS_CREATOR]->(person2)
WITH DISTINCT person1, person2, city1, score + (CASE WHEN m.id IS NULL THEN 0 ELSE  1 END) AS score
OPTIONAL MATCH (person1)-[:LIKES]->(m:Post:Comment)-[:HAS_CREATOR]->(person2)
WITH DISTINCT person1, person2, city1, score + (CASE WHEN m.id IS NULL THEN 0 ELSE 10 END) AS score
OPTIONAL MATCH (person1)<-[:HAS_CREATOR]-(m:Post:Comment)<-[:LIKES]-(person2)
WITH DISTINCT person1, person2, city1, score + (CASE WHEN m.id IS NULL THEN 0 ELSE  1 END) AS score
WITH city1, max(score) AS topScore, collect({score: score, person1Id: person1.id, person2Id: person2.id}) AS cands
UNWIND cands AS c
WITH city1, topScore, c WHERE c.score = topScore
WITH city1, topScore, min(c.person1Id) AS topPerson1Id, collect(c) AS cands
UNWIND cands AS c
WITH city1, topScore, topPerson1Id, c WHERE c.person1Id = topPerson1Id
WITH city1, topScore, topPerson1Id, min(c.person2Id) AS topPerson2Id
RETURN
  topPerson1Id AS `top.person1Id`,
  topPerson2Id AS `top.person2Id`,
  city1.name AS `city1.name`,
  topScore AS `top.score`
ORDER BY
  topScore DESC,
  topPerson1Id ASC,
  topPerson2Id ASC
LIMIT 100
