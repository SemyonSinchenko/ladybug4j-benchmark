SELECT count(*) AS triangles
FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[r:Comment_REPLY_OF_Message]->(m:Message)-[ht:Message_HAS_TAG_Tag]->(t:Tag)<-[ct:Comment_HAS_TAG_Tag]-(c:Comment)
    COLUMNS (1 AS one)
);
