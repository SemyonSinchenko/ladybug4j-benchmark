SELECT src AS account, count(*) AS flagged
FROM Account_Transfer_Account
WHERE amount > CAST(9500 AS DECIMAL(18, 2))
GROUP BY src
ORDER BY account, flagged
