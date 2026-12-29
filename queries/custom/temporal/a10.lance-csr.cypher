MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE CASE WHEN t.amount >= 9000 AND t.amount < 10000 THEN 5
           WHEN t.amount * 1.08 > 20000 THEN 3
           WHEN t.ts >= datetime('2024-12-01T00:00:00Z') THEN 1
           ELSE 0 END
      + CASE WHEN t.amount < 100 THEN 2 ELSE 0 END >= 3
RETURN a.id AS account, count(*) AS flagged
ORDER BY account, flagged
