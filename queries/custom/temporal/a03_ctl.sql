SELECT currency, count(*) AS transfers, sum(CAST(amount * 100 AS BIGINT)) AS cents
FROM Account_Transfer_Account
GROUP BY currency
ORDER BY currency, transfers, cents
