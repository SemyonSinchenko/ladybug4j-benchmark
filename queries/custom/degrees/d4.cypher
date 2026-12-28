MATCH (a:Person)-[:KNOWS]-(:Person)-[:KNOWS]-(c:Person)
WHERE a <> c
WITH a, count(DISTINCT c) AS n2
RETURN count(*) AS persons, sum(n2) AS totalN2, max(n2) AS maxN2
