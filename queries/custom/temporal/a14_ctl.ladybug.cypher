MATCH (:Account)-[t1:Transfer]->(:Account)-[t2:Transfer]->(:Account)
RETURN count(*) AS paths, sum(CAST(t1.amount * 100 AS INT64) + CAST(t2.amount * 100 AS INT64)) AS cents
