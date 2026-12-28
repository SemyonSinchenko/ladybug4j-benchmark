MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
RETURN count(*) AS comments, sum(c.length * 0.5) AS half
