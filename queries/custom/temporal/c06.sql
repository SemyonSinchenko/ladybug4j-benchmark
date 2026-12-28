WITH
  e AS (SELECT src, dst, ts FROM Account_Transfer_Account WHERE amount >= 15000.00),
  p AS (
    SELECT e1.src AS a, e2.dst AS b
    FROM e e1 JOIN e e2 ON e2.src = e1.dst
    WHERE e1.src < 1000 AND e2.ts > e1.ts AND e2.ts - e1.ts < INTERVAL 24 HOUR
    UNION ALL
    SELECT e1.src AS a, e3.dst AS b
    FROM e e1 JOIN e e2 ON e2.src = e1.dst JOIN e e3 ON e3.src = e2.dst
    WHERE e1.src < 1000 AND e2.ts > e1.ts AND e3.ts > e2.ts AND e3.ts - e1.ts < INTERVAL 24 HOUR
  )
SELECT DISTINCT a AS source, b AS target FROM p
ORDER BY source, target
