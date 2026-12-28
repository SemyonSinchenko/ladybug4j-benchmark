MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE CASE WHEN t.amount >= 9000 AND t.amount < 10000 THEN 5
           WHEN t.channel = 'api' THEN 2
           WHEN t.currency <> 'USD' THEN 1
           ELSE 0 END >= 2
RETURN a.id AS account, count(*) AS flagged
ORDER BY account, flagged
