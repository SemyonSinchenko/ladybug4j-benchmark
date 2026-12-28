SELECT count(*) AS paths, sum(CAST(t1.amount * 100 AS BIGINT) + CAST(t2.amount * 100 AS BIGINT)) AS cents
FROM Account_Transfer_Account t1 JOIN Account_Transfer_Account t2 ON t2.src = t1.dst
WHERE t1.amount >= CAST(19980 AS DECIMAL(18, 2)) AND t1.amount < CAST(20000 AS DECIMAL(18, 2))
  AND t2.amount >= CAST(19980 AS DECIMAL(18, 2)) AND t2.amount < CAST(20000 AS DECIMAL(18, 2))
