SELECT currency, count(*) AS transfers, sum(CAST(amount * 100 AS BIGINT)) AS cents
FROM Account_Transfer_Account
WHERE ts >= TIMESTAMP '2024-10-23 00:00:00' AND ts < TIMESTAMP '2025-01-01 00:00:00'
GROUP BY currency
ORDER BY currency, transfers, cents
