MATCH (c:Comment)-[:REPLY_OF]->(m:Message)-[:HAS_TAG]->(t:Tag)<-[:HAS_TAG]-(c)
RETURN count(*) AS triangles
