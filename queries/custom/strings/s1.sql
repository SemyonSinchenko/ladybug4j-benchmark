SELECT count(*) AS messages, count(DISTINCT pid) AS creators
FROM GRAPH_TABLE (g
    MATCH (m:Message)-[hc:Message_HAS_CREATOR_Person]->(p:Person)
    WHERE regexp_full_match(m.content, '.*[0-9]{4}.*')
    COLUMNS (p.id AS pid)
);
