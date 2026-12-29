MATCH (m:Message)-[:HAS_CREATOR]->(p:Person)
RETURN count(*) AS messages, min(m.length) AS minLength, max(m.length) AS maxLength
