SELECT count(*) AS pairs, min(ag) AS minGender, max(ab) AS maxBrowser,
       min(bb) AS minBrowser, max(bip) AS maxIp
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k:Person_KNOWS_Person]-(b:Person)
    COLUMNS (a.gender AS ag, a.browserUsed AS ab, b.browserUsed AS bb, b.locationIP AS bip)
);
