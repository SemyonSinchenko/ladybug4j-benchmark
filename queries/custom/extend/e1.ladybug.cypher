MATCH (p:Person {id: $personId})<-[:HAS_CREATOR]-(m:Post:Comment)
WHERE m.creationDate >= $since
RETURN count(*) AS messages, max(m.length) AS maxLength
