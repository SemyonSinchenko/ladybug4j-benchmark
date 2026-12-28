SELECT count(*) AS count
FROM GRAPH_TABLE (g
    MATCH (person1:Person)-[k:Person_KNOWS_Person]-(person2:Person)-[k2:Person_KNOWS_Person]-(person3:Person)-[hi:Person_HAS_INTEREST_Tag]->(t:Tag)
    WHERE person1.id <> person3.id
    COLUMNS (person1.id AS p1, person3.id AS p3)
) x
WHERE NOT EXISTS (
    SELECT 1 FROM Person_KNOWS_Person k
    WHERE (k.src = x.p1 AND k.dst = x.p3) OR (k.src = x.p3 AND k.dst = x.p1)
);
