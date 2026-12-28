MATCH (a:Person)-[:HAS_INTEREST]->(:Tag)<-[:HAS_TAG]-(m:Post)
WITH a, m, count(*) AS tags
MATCH (a)-[:KNOWS]-(:Person)-[:LIKES]->(m)
WITH a, m, tags, count(*) AS likers
RETURN count(*) AS pairs, sum(tags) AS tags, sum(likers) AS likers,
       sum(tags * likers) AS weight
