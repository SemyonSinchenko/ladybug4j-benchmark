SELECT count(*) AS count
FROM GRAPH_TABLE (g
    MATCH (co:Country)<-[e1:City_IS_PART_OF_Country]-(ci:City)<-[e2:Person_IS_LOCATED_IN_City]-(p:Person)<-[e3:Forum_HAS_MEMBER_Person]-(f:Forum)-[e4:Forum_CONTAINER_OF_Post]->(po:Post)<-[e5:Comment_REPLY_OF_Post]-(c:Comment)-[e6:Comment_HAS_TAG_Tag]->(t:Tag)-[e7:Tag_HAS_TYPE_TagClass]->(tc:TagClass)
    COLUMNS (1 AS one)
);
