SELECT count(*) AS transfers, sum(CAST(amount * 100 AS BIGINT)) AS cents
FROM Account_Transfer_Account
WHERE amount >= CAST(19980 AS DECIMAL(18, 2)) AND amount < CAST(20000 AS DECIMAL(18, 2))
