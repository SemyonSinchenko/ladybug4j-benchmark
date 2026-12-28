MATCH (p1:Person)-[:HAS_INTEREST]->(t1:Tag)<-[:HAS_INTEREST]-(p2:Person)-[:HAS_INTEREST]->(t2:Tag)<-[:HAS_INTEREST]-(p1)
WHERE p1.id IN $personIds AND p1 <> p2 AND t1.id < t2.id
RETURN count(*) AS cycles
