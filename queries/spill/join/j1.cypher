MATCH (a:Person)-[:HAS_INTEREST]->(:Tag)<-[:HAS_TAG]-(m:Comment)
WITH a, m, count(*) AS tags
MATCH (a)-[:KNOWS]-(:Person)-[:LIKES]->(m)
RETURN count(*) AS likes, sum(tags) AS weighted, sum(m.length) AS likedLength
