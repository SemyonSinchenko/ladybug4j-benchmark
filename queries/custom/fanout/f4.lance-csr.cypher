MATCH (t:Tag {name: $tag})<-[:HAS_TAG]-(m:Post:Comment)-[:HAS_CREATOR]->(p:Person)-[:KNOWS]-(f:Person)
RETURN count(*) AS paths, count(DISTINCT f) AS friends
