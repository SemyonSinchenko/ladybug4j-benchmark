SELECT src AS account, count(*) AS flagged
FROM Account_Transfer_Account
WHERE CASE WHEN amount >= 9000 AND amount < 10000 THEN 5
           WHEN amount * 1.08::DOUBLE > 20000 THEN 3
           WHEN ts >= TIMESTAMP '2024-12-01 00:00:00' THEN 1
           ELSE 0 END
      + CASE WHEN amount < 100 THEN 2 ELSE 0 END >= 3
GROUP BY src
ORDER BY account, flagged
