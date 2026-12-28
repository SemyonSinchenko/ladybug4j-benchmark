WITH inv AS (
    SELECT src, dst FROM Person_INVEST_Company
    WHERE createTime > $startTime AND createTime < $endTime AND src IN ($pid1, $pid2)
), c AS (
    SELECT count(DISTINCT dst) FILTER (WHERE src = $pid1) AS n1,
           count(DISTINCT dst) FILTER (WHERE src = $pid2) AS n2,
           (SELECT count(*) FROM (SELECT dst FROM inv WHERE src = $pid1
                                  INTERSECT SELECT dst FROM inv WHERE src = $pid2)) AS inter
    FROM inv
)
SELECT CASE WHEN n1 + n2 - inter = 0 THEN 0.0
            ELSE round(1.0 * inter / (n1 + n2 - inter), 3) END AS jaccardSimilarity
FROM c
WHERE EXISTS (SELECT 1 FROM Person WHERE id = $pid1) AND EXISTS (SELECT 1 FROM Person WHERE id = $pid2);
