MATCH (:Account)-[t:Transfer]->(:Account)
WITH (t.amount * CAST(1.08 AS DECIMAL(3, 2)) - t.amount * CAST(0.015 AS DECIMAL(4, 3)) + CAST(25.00 AS DECIMAL(4, 2))) * CAST(0.97 AS DECIMAL(3, 2)) AS net
WHERE net > CAST(9000.00 AS DECIMAL(18, 2))
RETURN count(*) AS transfers, sum(CAST(net * CAST(10000000 AS DECIMAL(8, 0)) AS INT64)) AS units
