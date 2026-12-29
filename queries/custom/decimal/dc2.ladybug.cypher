MATCH (:Account)-[t:Transfer]->(:Account)
WITH t.amount + CAST(12.50 AS DECIMAL(4, 2)) - CAST(0.99 AS DECIMAL(3, 2)) AS gross
WHERE gross > CAST(9999.99 AS DECIMAL(18, 2))
RETURN count(*) AS transfers, sum(CAST(gross * CAST(100 AS DECIMAL(3, 0)) AS INT64)) AS cents
