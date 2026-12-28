MATCH (a:Person)-[:HAS_INTEREST]->(t:Tag)<-[:HAS_INTEREST]-(c:Person)
WHERE a <> c
RETURN count(*) AS paths
