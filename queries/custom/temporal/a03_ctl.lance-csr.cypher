MATCH (a:Account)-[t:Transfer]->(:Account)
RETURN t.currency AS currency, count(*) AS transfers, sum(toInteger(t.amount * 100)) AS cents
ORDER BY currency, transfers, cents
