SELECT count(*) AS flagged, count(DISTINCT src) AS accounts, sum(CAST(amount * 100 AS BIGINT)) AS cents
FROM Account_Transfer_Account
WHERE ts >= TIMESTAMP '2024-10-01 00:00:00' AND ts < TIMESTAMP '2024-10-08 00:00:00'
  AND amount * CAST(1.08 AS DECIMAL(3, 2)) + amount * CAST(0.015 AS DECIMAL(4, 3))
      + CAST(25 AS DECIMAL(18, 2)) > CAST(20000 AS DECIMAL(18, 2))
