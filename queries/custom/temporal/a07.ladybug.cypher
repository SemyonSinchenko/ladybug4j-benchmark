MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.ts >= timestamp('2024-10-01 00:00:00') AND t.ts < timestamp('2024-10-03 00:00:00')
  AND t.amount + t.amount * CAST(0.08 AS DECIMAL(3, 2)) > CAST(10000 AS DECIMAL(18, 2))
RETURN a.id AS account, count(*) AS transfers, sum(CAST(t.amount * 100 AS INT64)) AS cents
ORDER BY account, transfers, cents
