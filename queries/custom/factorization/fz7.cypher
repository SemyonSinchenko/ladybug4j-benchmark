MATCH (f:Person)-[:KNOWS]-(p:Person)-[:HAS_INTEREST]->(t:Tag), (p)-[:WORK_AT]->(o:Company)
RETURN count(*) AS stars
