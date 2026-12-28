SELECT count(*) AS count
FROM GRAPH_TABLE (g
    MATCH (p1:Person)-[k:Person_KNOWS_Person]-(p2:Person),
          (p1:Person)<-[hc:Comment_HAS_CREATOR_Person]-(co:Comment)-[rop:Comment_REPLY_OF_Post]->(po:Post)-[pc:Post_HAS_CREATOR_Person]->(p2:Person)
    COLUMNS (1 AS one)
);
