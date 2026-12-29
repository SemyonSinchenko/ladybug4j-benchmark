MATCH (:Account)-[t:Transfer]->(:Account)
RETURN sum(CAST(floor(t.amount) AS INT64)) AS sumFloor,
       sum(CAST(ceil(t.amount) AS INT64)) AS sumCeil,
       sum(CAST(abs(t.amount - CAST(10000.00 AS DECIMAL(18, 2))) * CAST(100 AS DECIMAL(3, 0)) AS INT64)) AS sumAbsCents,
       sum(CAST((t.amount % CAST(100.00 AS DECIMAL(18, 2))) * CAST(100 AS DECIMAL(3, 0)) AS INT64)) AS sumModCents
