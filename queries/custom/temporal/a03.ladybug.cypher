MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.ts >= timestamp('2024-10-23 00:00:00') AND t.ts < timestamp('2025-01-01 00:00:00')
RETURN t.currency AS currency, count(*) AS transfers, sum(CAST(t.amount * 100 AS INT64)) AS cents
ORDER BY currency, transfers, cents
