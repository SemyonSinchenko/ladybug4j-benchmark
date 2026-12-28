SELECT count(*) AS triangles
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k:Person_KNOWS_Person]-(b:Person)-[i1:Person_HAS_INTEREST_Tag]->(t:Tag)<-[i2:Person_HAS_INTEREST_Tag]-(a:Person)
    WHERE a.id < b.id
    COLUMNS (1 AS one)
);
