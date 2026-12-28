SELECT count(*) AS paths, sum(CAST(t1.amount * 100 AS BIGINT) + CAST(t2.amount * 100 AS BIGINT)) AS cents
FROM Account_Transfer_Account t1 JOIN Account_Transfer_Account t2 ON t2.src = t1.dst
