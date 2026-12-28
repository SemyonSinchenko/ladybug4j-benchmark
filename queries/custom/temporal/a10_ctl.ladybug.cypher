MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.amount >= 9000
RETURN a.id AS account, count(*) AS flagged
ORDER BY account, flagged
