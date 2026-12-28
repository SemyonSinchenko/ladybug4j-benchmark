MATCH (a:Person)-[:KNOWS]-(b:Person)<-[:HAS_CREATOR]-(m:Post)
RETURN count(*) AS paths, sum(m.length) AS totalLength, avg(m.length) AS avgLength
