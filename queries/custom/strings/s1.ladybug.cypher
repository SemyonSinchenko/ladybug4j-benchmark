MATCH (m:Post:Comment)-[:HAS_CREATOR]->(p:Person)
WHERE m.content =~ '.*[0-9]{4}.*'
RETURN count(*) AS messages, count(DISTINCT p) AS creators
