MATCH (:Account)-[t1:Transfer]->(:Account)-[t2:Transfer]->(:Account)
WHERE t1.amount >= 19980 AND t1.amount < 20000
  AND t2.amount >= 19980 AND t2.amount < 20000
RETURN count(*) AS paths, sum(toInteger(t1.amount * 100) + toInteger(t2.amount * 100)) AS cents
