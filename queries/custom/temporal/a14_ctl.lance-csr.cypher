MATCH (:Account)-[t1:Transfer]->(:Account)-[t2:Transfer]->(:Account)
RETURN count(*) AS paths, sum(toInteger(t1.amount * 100) + toInteger(t2.amount * 100)) AS cents
