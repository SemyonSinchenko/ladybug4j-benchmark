MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.ts >= datetime('2024-10-01T00:00:00Z') AND t.ts < datetime('2024-10-03T00:00:00Z')
  AND t.amount * 1.08 > 10000
RETURN a.id AS account, count(*) AS transfers, sum(toInteger(t.amount * 100)) AS cents
ORDER BY account, transfers, cents
