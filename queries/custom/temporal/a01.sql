SELECT src AS account, count(*) AS transfers, sum(CAST(amount * 100 AS BIGINT)) AS cents
FROM Account_Transfer_Account
WHERE ts >= TIMESTAMP '2024-10-01 00:00:00' AND ts < TIMESTAMP '2024-10-03 00:00:00'
  AND amount * 1.08::DOUBLE > 10000
GROUP BY src
ORDER BY account, transfers, cents
