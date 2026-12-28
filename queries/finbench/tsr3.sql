WITH e AS (
    SELECT count(*) AS numEdge2,
           count(*) FILTER (WHERE s.isBlocked AND t.amount > $threshold) AS numEdge1
    FROM Account_TRANSFER_Account t JOIN Account s ON s.id = t.src
    WHERE t.dst = $id AND t.createTime > $startTime AND t.createTime < $endTime
)
SELECT CASE WHEN numEdge2 = 0 THEN -1.0 ELSE round(1.0 * numEdge1 / numEdge2, 3) END AS blockRatio
FROM Account a, e
WHERE a.id = $id;
