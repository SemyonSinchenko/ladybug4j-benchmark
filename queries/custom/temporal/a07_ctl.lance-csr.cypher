MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.amount * 100 + t.amount * 8 > 1000000
RETURN a.id AS account, count(*) AS transfers, sum(toInteger(t.amount * 100)) AS cents
ORDER BY account, transfers, cents
