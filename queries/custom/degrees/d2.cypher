MATCH (m:Message)<-[:LIKES]-(:Person)
RETURN m.id AS messageId, count(*) AS likes
ORDER BY likes DESC, messageId
LIMIT 20
