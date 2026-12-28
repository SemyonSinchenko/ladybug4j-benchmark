SELECT count(*) AS messages, sum(len * 0.25 + 1.0) AS weighted, sum(len // 8) AS intDiv, sum(len / 8.0) AS dblDiv
FROM GRAPH_TABLE (g
    MATCH (m:Message)-[hc:Message_HAS_CREATOR_Person]->(p:Person)
    WHERE m.length % 7 = 3 AND m.length * 1.5 - 20.0 > 40.0
    COLUMNS (m.length AS len)
);
