MATCH (post:Post {id: $postId})<-[:REPLY_OF*1..4]-(c:Comment)-[:HAS_CREATOR]->(p:Person)
RETURN count(*) AS replies, count(DISTINCT p) AS repliers
