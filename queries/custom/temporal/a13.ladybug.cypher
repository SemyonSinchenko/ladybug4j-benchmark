MATCH (:Account)-[t:Transfer]->(:Account)
WHERE t.amount >= CAST(19998 AS DECIMAL(18, 2)) AND t.amount < CAST(20000 AS DECIMAL(18, 2))
RETURN count(*) AS transfers, sum(CAST(t.amount * 100 AS INT64)) AS cents
