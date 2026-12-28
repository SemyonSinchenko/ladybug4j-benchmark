MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.amount > CAST(9500 AS DECIMAL(18, 2))
RETURN a.id AS account, count(*) AS flagged
ORDER BY account, flagged
