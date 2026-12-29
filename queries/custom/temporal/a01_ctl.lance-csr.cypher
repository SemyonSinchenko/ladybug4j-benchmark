MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.amount * 1.08 > 10000
RETURN a.id AS account, count(*) AS transfers, sum(toInteger(t.amount * 100)) AS cents
ORDER BY account, transfers, cents
