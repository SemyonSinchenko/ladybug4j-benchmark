WITH w AS (
    SELECT src AS mid, sum(amount) AS sumEdge2 FROM Account_WITHDRAW_Account
    WHERE dst = $id AND createTime > $startTime AND createTime < $endTime AND amount > $threshold2
    GROUP BY src
), t AS (
    SELECT dst AS mid, count(*) AS numEdge1, sum(amount) AS sumEdge1 FROM Account_TRANSFER_Account
    WHERE createTime > $startTime AND createTime < $endTime AND amount > $threshold1
      AND dst IN (SELECT mid FROM w)
    GROUP BY dst
)
SELECT mid AS midId, round(sumEdge1, 3) AS sumEdge1Amount, round(sumEdge2, 3) AS sumEdge2Amount
FROM w JOIN t USING (mid)
WHERE numEdge1 > 3
ORDER BY sumEdge2Amount DESC, midId;
