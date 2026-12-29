MATCH (:Account)-[t:Transfer]->(:Account)
RETURN t.currency AS currency, count(*) AS transfers,
       sum(CAST(t.amount * CAST(1.0825 AS DECIMAL(5, 4)) * CAST(1000000 AS DECIMAL(7, 0)) AS INT64)) AS micros
ORDER BY currency
