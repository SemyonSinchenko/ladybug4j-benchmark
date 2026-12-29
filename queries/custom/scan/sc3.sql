SELECT count(*) AS messages, count(content) AS withContent, min(content) AS minContent, max(content) AS maxContent
FROM GRAPH_TABLE (g
    MATCH (m:Message)-[hc:Message_HAS_CREATOR_Person]->(p:Person)
    COLUMNS (m.content AS content)
);
