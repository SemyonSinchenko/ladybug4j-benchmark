MATCH (c:Comment)-[:REPLY_OF]->(m:Post:Comment)-[:HAS_TAG]->(t:Tag)<-[:HAS_TAG]-(c)
RETURN count(*) AS triangles
