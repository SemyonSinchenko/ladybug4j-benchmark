SELECT count(*) AS count
FROM GRAPH_TABLE (g
    MATCH (t:Tag)<-[mht:Message_HAS_TAG_Tag]-(message:Message)-[mhc:Message_HAS_CREATOR_Person]->(creator:Person)
    COLUMNS (message.id AS messageId)
) m
LEFT JOIN Comment_REPLY_OF_Message r ON m.messageId = r.dst
LEFT JOIN Person_LIKES_Message l ON m.messageId = l.dst;
