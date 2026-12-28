MATCH (p:Person {id: $personId})-[:KNOWS]-(f:Person)-[:KNOWS]-(ff:Person)
WHERE ff <> p AND ff.gender = 'female' AND ff.birthday >= $bornAfter
RETURN count(DISTINCT ff) AS candidates
