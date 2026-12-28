SELECT count(*) AS pairs
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k:Person_KNOWS_Person]-(b:Person)
    WHERE (a.gender = 'male'
            AND (b.browserUsed IN ('Chrome', 'Firefox') OR NOT (starts_with(b.locationIP, '1'))))
       OR (a.gender = 'female'
            AND NOT (b.browserUsed = 'Safari' OR (b.gender = 'female' AND a.browserUsed <> b.browserUsed)))
       OR (NOT (a.browserUsed = 'Opera') AND b.browserUsed = 'Opera' AND a.locationIP < b.locationIP)
    COLUMNS (1 AS one)
);
