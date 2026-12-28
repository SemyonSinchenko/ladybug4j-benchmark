SELECT count(*) AS cycles
FROM GRAPH_TABLE (g
    MATCH (p1:Person)-[h1:Person_HAS_INTEREST_Tag]->(t1:Tag)<-[h2:Person_HAS_INTEREST_Tag]-(p2:Person)-[h3:Person_HAS_INTEREST_Tag]->(t2:Tag)<-[h4:Person_HAS_INTEREST_Tag]-(p1:Person)
    WHERE list_contains($personIds, p1.id) AND p1.id <> p2.id AND t1.id < t2.id
    COLUMNS (1 AS one)
);
