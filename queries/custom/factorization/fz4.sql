SELECT count(*) AS paths, sum(len) AS totalLength, avg(len) AS avgLength
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k:Person_KNOWS_Person]-(b:Person)<-[hc:Post_HAS_CREATOR_Person]-(m:Post)
    COLUMNS (m.length AS len)
);
