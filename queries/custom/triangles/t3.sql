SELECT count(*) AS triangles
FROM GRAPH_TABLE (g
    MATCH (p1:Person)-[l:Person_LIKES_Message]->(m:Message)-[hc:Message_HAS_CREATOR_Person]->(p2:Person)-[k:Person_KNOWS_Person]-(p1:Person)
    COLUMNS (1 AS one)
);
