SELECT messageId, count(*) AS likes
FROM GRAPH_TABLE (g
    MATCH (m:Message)<-[l:Person_LIKES_Message]-(p:Person)
    COLUMNS (m.id AS messageId)
)
GROUP BY messageId
ORDER BY likes DESC, messageId
LIMIT 20;
