SELECT count(*) AS comments
FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[h:Comment_HAS_CREATOR_Person]->(p:Person)
    WHERE (c.length > 3 AND c.length < 1500 AND c.id % 2 = 0 AND p.id % 3 <> 1)
       OR (c.browserUsed = p.browserUsed AND c.length % 3 = 0 AND c.id % 5 < 3 AND p.gender = 'female')
       OR (c.creationDate > p.creationDate AND c.length >= 80 AND c.id % 7 > 2 AND c.browserUsed <> 'Firefox')
       OR (p.gender = 'male' AND c.length % 4 = 1 AND p.id % 11 < 6 AND c.id % 3 = 2)
    COLUMNS (1 AS one)
);
