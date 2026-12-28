SELECT count(*) AS count
FROM GRAPH_TABLE (g
    MATCH (tag1:Tag)<-[ht:Message_HAS_TAG_Tag]-(m:Message)<-[ro:Comment_REPLY_OF_Message]-(c:Comment)-[ht1:Comment_HAS_TAG_Tag]->(tag2:Tag)
    WHERE tag1.id <> tag2.id
    COLUMNS (tag1.id AS tag1Id, c.id AS commentId)
) x
WHERE NOT EXISTS (
    SELECT 1 FROM Comment_HAS_TAG_Tag h WHERE h.src = x.commentId AND h.dst = x.tag1Id
);
