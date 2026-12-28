WITH ein AS (
    SELECT count(DISTINCT src) AS numSrc, coalesce(sum(amount), 0.0) AS sumIn FROM Account_TRANSFER_Account
    WHERE dst = $id AND createTime > $startTime AND createTime < $endTime AND amount > $threshold
), eout AS (
    SELECT count(DISTINCT dst) AS numDst, count(*) AS numEdge2, sum(amount) AS sumOut FROM Account_TRANSFER_Account
    WHERE src = $id AND createTime > $startTime AND createTime < $endTime AND amount > $threshold
)
SELECT numSrc, numDst,
       CASE WHEN numEdge2 = 0 THEN -1.0 ELSE round(sumIn / sumOut, 3) END AS inOutRatio
FROM Account a, ein, eout
WHERE a.id = $id;
