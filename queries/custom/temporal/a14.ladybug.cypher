MATCH (:Account)-[t1:Transfer]->(:Account)-[t2:Transfer]->(:Account)
WHERE t1.amount >= CAST(19980 AS DECIMAL(18, 2)) AND t1.amount < CAST(20000 AS DECIMAL(18, 2))
  AND t2.amount >= CAST(19980 AS DECIMAL(18, 2)) AND t2.amount < CAST(20000 AS DECIMAL(18, 2))
RETURN count(*) AS paths, sum(CAST(t1.amount * 100 AS INT64) + CAST(t2.amount * 100 AS INT64)) AS cents
