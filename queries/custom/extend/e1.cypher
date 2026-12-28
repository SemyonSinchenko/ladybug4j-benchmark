MATCH (p:Person {id: $personId})<-[:HAS_CREATOR]-(m:Message)
WHERE m.creationDate >= $since
RETURN count(*) AS messages, max(m.length) AS maxLength
