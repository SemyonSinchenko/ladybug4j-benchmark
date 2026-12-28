SELECT count(*) AS paths
FROM GRAPH_TABLE (g
    MATCH (f:Person)-[k:Person_KNOWS_Person]-(p:Person)-[l:Person_LIKES_Message]->(m:Message)-[hc:Message_HAS_CREATOR_Person]->(c:Person)
    WHERE l.creationDate >= $lo AND l.creationDate < $hi
    COLUMNS (1 AS one)
);
