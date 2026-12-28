WITH
  e AS (SELECT src, dst, ts FROM Account_Transfer_Account WHERE amount >= 15000.00),
  p AS (
    SELECT e1.src AS a, e2.dst AS b
    FROM e e1 JOIN e e2 ON e2.src = e1.dst
    WHERE e1.src < 1000
    UNION ALL
    SELECT e1.src AS a, e3.dst AS b
    FROM e e1 JOIN e e2 ON e2.src = e1.dst JOIN e e3 ON e3.src = e2.dst
    WHERE e1.src < 1000
    UNION ALL
    SELECT e1.src AS a, e4.dst AS b
    FROM e e1 JOIN e e2 ON e2.src = e1.dst JOIN e e3 ON e3.src = e2.dst JOIN e e4 ON e4.src = e3.dst
    WHERE e1.src < 1000
  )
SELECT DISTINCT a AS source, b AS target FROM p
ORDER BY source, target
