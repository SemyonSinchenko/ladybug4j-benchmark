SELECT count(*) AS comments
FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[h:Comment_HAS_CREATOR_Person]->(p:Person)
    WHERE NOT (
        ((c.length > 10 AND NOT (c.id % 2 = 0 OR p.id % 3 = 0))
          OR (c.browserUsed = p.browserUsed
              AND (c.length % 5 < 2 OR NOT (p.gender = 'male' AND c.id % 7 = 3))))
        AND (NOT ((c.creationDate > p.creationDate AND c.length < 200)
                  OR (c.id % 11 > 5 AND NOT (p.id % 13 < 4)))
             OR ((c.browserUsed = 'Chrome' OR c.browserUsed = 'Safari')
                 AND NOT (p.browserUsed = 'Opera' OR c.length % 3 = 1)))
      )
  AND ((c.id % 17 < 9 AND (p.gender = 'female' OR c.length > 85))
       OR NOT (c.id % 19 > 4 AND (c.length % 2 = 0 OR p.id % 5 = 0)))
  AND (NOT (c.creationDate < p.creationDate AND c.id % 23 = 0)
       OR (p.browserUsed <> c.browserUsed AND NOT (c.length % 7 = 6 OR p.id % 29 > 20)))
    COLUMNS (1 AS one)
);
