MATCH (t:Tag {name: $tag})<-[:HAS_TAG]-(m:Message)-[:HAS_CREATOR]->(p:Person)-[:KNOWS]-(f:Person)
RETURN count(*) AS paths, count(DISTINCT f) AS friends
