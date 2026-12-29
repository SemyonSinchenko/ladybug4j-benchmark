MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.ts >= datetime('2024-10-01T00:00:00Z') AND t.ts < datetime('2024-11-01T00:00:00Z')
  AND CASE WHEN t.amount >= 9000 AND t.amount < 10000 THEN 5
           WHEN t.channel = 'api' THEN 2
           WHEN t.currency <> 'USD' THEN 1
           ELSE 0 END >= 2
RETURN a.id AS account, count(*) AS flagged
ORDER BY account, flagged
