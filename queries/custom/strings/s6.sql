SELECT count(*) AS pairs, max(pair) AS maxPair
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k:Person_KNOWS_Person]-(b:Person)
    WHERE (a.lastName || ', ' || a.firstName) < (b.lastName || ', ' || b.firstName)
      AND contains(b.firstName || ' ' || b.lastName, 'an')
    COLUMNS (a.firstName || ' & ' || b.firstName AS pair)
);
