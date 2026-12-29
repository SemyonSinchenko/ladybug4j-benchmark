MATCH (:Account)-[t:Transfer]->(:Account)
RETURN count(*) AS transfers, sum(toInteger(t.amount * 100)) AS cents
