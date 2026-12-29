MATCH (m:Post:Comment)-[:HAS_CREATOR]->(p:Person)
RETURN count(*) AS messages, count(m.content) AS withContent, min(m.content) AS minContent, max(m.content) AS maxContent
