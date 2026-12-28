MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.ts >= timestamp('2024-10-01 00:00:00') AND t.ts < timestamp('2024-10-08 00:00:00')
  AND t.amount * CAST(1.08 AS DECIMAL(3, 2)) + t.amount * CAST(0.015 AS DECIMAL(4, 3))
      + CAST(25 AS DECIMAL(18, 2)) > CAST(20000 AS DECIMAL(18, 2))
RETURN count(*) AS flagged, count(DISTINCT a) AS accounts, sum(CAST(t.amount * 100 AS INT64)) AS cents
