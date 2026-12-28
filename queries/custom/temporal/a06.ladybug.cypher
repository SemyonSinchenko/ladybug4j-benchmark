MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.ts >= timestamp('2024-10-01 00:00:00') AND t.ts < timestamp('2024-11-01 00:00:00')
WITH a.id AS account,
     sum(CASE WHEN t.amount >= 9000 AND t.amount < 10000 THEN 5
              WHEN t.channel = 'api' THEN 2
              WHEN t.currency <> 'USD' THEN 1
              ELSE 0 END) AS score
WHERE score >= 40
RETURN account, score
ORDER BY score DESC, account
