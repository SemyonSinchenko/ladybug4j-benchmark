MATCH (tag1:Tag)<-[:HAS_TAG]-(message:Post:Comment)<-[:REPLY_OF]-(comment:Comment)-[:HAS_TAG]->(tag2:Tag)
WHERE tag1 <> tag2
RETURN count(*) AS count
