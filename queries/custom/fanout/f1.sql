SELECT count(*) AS paths, sum(len) AS totalLength
FROM GRAPH_TABLE (g
    MATCH (p:Person)<-[hc:Message_HAS_CREATOR_Person]-(m:Message)
    COLUMNS (m.length AS len)
);
