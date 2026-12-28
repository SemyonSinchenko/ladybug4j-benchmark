SELECT src AS account, count(*) AS flagged
FROM Account_Transfer_Account
WHERE amount * CAST(1.08 AS DECIMAL(3, 2)) - amount * CAST(0.015 AS DECIMAL(4, 3))
      + CAST(25 AS DECIMAL(18, 2)) > CAST(9500 AS DECIMAL(18, 2))
GROUP BY src
ORDER BY account, flagged
