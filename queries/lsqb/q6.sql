SELECT count(*) AS count
FROM GRAPH_TABLE (g
    MATCH (person1:Person)-[k:Person_KNOWS_Person]-(person2:Person)-[k2:Person_KNOWS_Person]-(person3:Person)-[hi:Person_HAS_INTEREST_Tag]->(t:Tag)
    WHERE person1.id <> person3.id
    COLUMNS (1 AS one)
);
