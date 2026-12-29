MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.ts >= datetime('2024-01-01T00:00:00Z') AND t.ts < datetime('2025-01-01T00:00:00Z')
  AND t.amount >= 9000 AND t.amount < 10000
WITH a.id AS account, datetime(date(t.ts)) AS day, count(*) AS transfers
WHERE transfers >= 5
RETURN account, day, transfers
ORDER BY account, day, transfers
