MATCH (p:Person {id: $personId})-[:KNOWS]-(f:Person)
RETURN count(f) AS friends, min(f.id) AS minFriend, max(f.id) AS maxFriend
