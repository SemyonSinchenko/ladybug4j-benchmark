SELECT count(*) AS stars
FROM GRAPH_TABLE (g
    MATCH (f:Person)-[k:Person_KNOWS_Person]-(p:Person)-[h:Person_HAS_INTEREST_Tag]->(t:Tag),
          (p:Person)-[w:Person_WORK_AT_Company]->(o:Company)
    COLUMNS (1 AS one)
);
