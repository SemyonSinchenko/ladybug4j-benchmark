SELECT count(*) AS comments,
       sum(CASE WHEN d < 0 THEN 0 - d ELSE d END / (1.0 + q)) AS s1,
       sum(((l * 3 + k * 7) % 13 * (q + 1) - (k % 7) * (l % 5)) * 1.0) AS s2,
       max(CASE WHEN l > k THEN (l - k) * 1.5 + q / 4.0 ELSE (k - l) * 0.5 - q / 8.0 END) AS m1,
       sum(((l + 1.0) / (k + 1.0)) * ((q + 2.0) / (l + 3.0)) + (k * 0.001) * (q * 0.01)) AS s3
FROM (
    SELECT l, k, q, (l - k) * 0.75 + q * 1.25 AS d
    FROM GRAPH_TABLE (g
        MATCH (c:Comment)-[h:Comment_HAS_CREATOR_Person]->(p:Person)
        COLUMNS (CAST(c.length AS BIGINT) AS l, c.id % 997 AS k, p.id % 101 AS q)
    )
);
