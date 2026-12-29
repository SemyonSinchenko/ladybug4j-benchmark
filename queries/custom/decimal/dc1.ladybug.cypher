MATCH (:Account)-[t:Transfer]->(:Account)
RETURN count(*) AS transfers, sum(CAST(t.amount * 100 AS INT64)) AS cents
