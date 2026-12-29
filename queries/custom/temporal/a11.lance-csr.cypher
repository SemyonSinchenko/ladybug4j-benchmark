MATCH (:Account)-[t:Transfer]->(:Account)
WHERE t.amount >= 19800 AND t.amount < 20000
RETURN count(*) AS transfers, sum(toInteger(t.amount * 100)) AS cents
