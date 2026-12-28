MATCH (p:Person)<-[:HAS_CREATOR]-(m:Message)
RETURN count(*) AS paths, sum(m.length) AS totalLength
