MATCH (p:Person)<-[:HAS_CREATOR]-(m:Post:Comment)
RETURN count(*) AS paths, sum(m.length) AS totalLength
