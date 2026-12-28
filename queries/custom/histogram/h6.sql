SELECT count(*) AS paths
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k:Person_KNOWS_Person]-(b:Person)<-[hm:Forum_HAS_MODERATOR_Person]-(f:Forum)
    WHERE a.creationDate < f.creationDate
    COLUMNS (1 AS one)
);
