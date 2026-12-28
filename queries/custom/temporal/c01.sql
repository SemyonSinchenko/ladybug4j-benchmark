WITH
  e AS (SELECT src, dst, ts FROM Account_Transfer_Account WHERE amount >= 15000.00),
  p AS (
    SELECT e1.src AS a, e2.dst AS b
    FROM e e1 JOIN e e2 ON e2.src = e1.dst
    WHERE e2.ts > e1.ts AND e2.ts - e1.ts < INTERVAL 24 HOUR
  )
SELECT count(DISTINCT a) AS accounts FROM p
