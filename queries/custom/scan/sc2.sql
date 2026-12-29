SELECT count(*) AS messages, min(len) AS minLength, max(len) AS maxLength
FROM GRAPH_TABLE (g
    MATCH (m:Message)-[hc:Message_HAS_CREATOR_Person]->(p:Person)
    COLUMNS (m.length AS len)
);
