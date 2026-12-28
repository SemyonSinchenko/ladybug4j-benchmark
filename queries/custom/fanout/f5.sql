SELECT count(*) AS paths, count(DISTINCT oid) AS coMembers
FROM GRAPH_TABLE (g
    MATCH (p:Person WHERE p.id = $personId)<-[m1:Forum_HAS_MEMBER_Person]-(f:Forum)-[m2:Forum_HAS_MEMBER_Person]->(o:Person)
    WHERE o.id <> p.id
    COLUMNS (o.id AS oid)
);
