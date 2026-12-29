MATCH (:Account)-[t:Transfer]->(:Account)
WITH t.amount AS a,
     CASE WHEN t.amount < CAST(100.00 AS DECIMAL(18, 2)) THEN 'a-micro'
          WHEN t.amount < CAST(1000.00 AS DECIMAL(18, 2)) THEN 'b-small'
          WHEN t.amount < CAST(9000.00 AS DECIMAL(18, 2)) THEN 'c-medium'
          WHEN t.amount < CAST(10000.00 AS DECIMAL(18, 2)) THEN 'd-near-threshold'
          ELSE 'e-large' END AS band
RETURN band, count(*) AS transfers, sum(CAST(a * 100 AS INT64)) AS cents
ORDER BY band
