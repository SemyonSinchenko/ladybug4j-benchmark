MATCH (m:Post:Comment)-[:HAS_CREATOR]->(p:Person)
WHERE m.length % 7 = 3 AND m.length * 1.5 - 20.0 > 40.0
RETURN count(*) AS messages, sum(m.length * 0.25 + 1.0) AS weighted, sum(m.length / 8) AS intDiv, sum(m.length / 8.0) AS dblDiv
