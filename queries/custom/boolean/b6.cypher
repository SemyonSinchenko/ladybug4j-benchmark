MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WHERE c.length > 40
RETURN count(*) AS comments
