WITH t AS (
    SELECT src, dst, amount FROM Account_TRANSFER_Account
    WHERE createTime > $startTime AND createTime < $endTime
), e3 AS (
    SELECT dst AS other, count(*) AS numEdge3, sum(amount) AS sumEdge3, max(amount) AS maxEdge3
    FROM t WHERE src = $id2 GROUP BY dst
), e2 AS (
    SELECT src AS other, count(*) AS numEdge2, sum(amount) AS sumEdge2, max(amount) AS maxEdge2
    FROM t WHERE dst = $id1 GROUP BY src
)
SELECT other AS otherId,
       numEdge2, round(sumEdge2, 3) AS sumEdge2Amount, round(maxEdge2, 3) AS maxEdge2Amount,
       numEdge3, round(sumEdge3, 3) AS sumEdge3Amount, round(maxEdge3, 3) AS maxEdge3Amount
FROM e3 JOIN e2 USING (other)
WHERE EXISTS (SELECT 1 FROM t WHERE src = $id1 AND dst = $id2)
ORDER BY sumEdge2Amount DESC, sumEdge3Amount DESC, otherId;
