MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.ts >= datetime('2024-10-23T00:00:00Z') AND t.ts < datetime('2025-01-01T00:00:00Z')
RETURN t.currency AS currency, count(*) AS transfers, sum(toInteger(t.amount * 100)) AS cents
ORDER BY currency, transfers, cents
