SELECT count(DISTINCT ffid) AS candidates
FROM GRAPH_TABLE (g
    MATCH (p:Person WHERE p.id = $personId)-[k1:Person_KNOWS_Person]-(f:Person)-[k2:Person_KNOWS_Person]-(ff:Person)
    WHERE ff.id <> p.id AND ff.gender = 'female' AND ff.birthday >= $bornAfter
    COLUMNS (ff.id AS ffid)
);
