SELECT src AS account, count(*) AS transfers, sum(CAST(amount * 100 AS BIGINT)) AS cents
FROM Account_Transfer_Account
WHERE amount + amount * CAST(0.08 AS DECIMAL(3, 2)) > CAST(10000 AS DECIMAL(18, 2))
GROUP BY src
ORDER BY account, transfers, cents
