MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.ts >= timestamp('2024-01-01 00:00:00') AND t.ts < timestamp('2025-01-01 00:00:00')
  AND t.amount >= 9000 AND t.amount < 10000
WITH a.id AS account, date_trunc('day', t.ts) AS day, count(*) AS transfers
WHERE transfers >= 5
RETURN account, day, transfers
ORDER BY account, day, transfers
