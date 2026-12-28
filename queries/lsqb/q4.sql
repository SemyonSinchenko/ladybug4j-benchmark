SELECT count(*) AS count
FROM GRAPH_TABLE (g
    MATCH (t:Tag)<-[mht:Message_HAS_TAG_Tag]-(message:Message)-[mhc:Message_HAS_CREATOR_Person]->(creator:Person),
          (message:Message)<-[lm:Person_LIKES_Message]-(liker:Person),
          (message:Message)<-[rpo:Comment_REPLY_OF_Message]-(c:Comment)
    COLUMNS (1 AS one)
);
