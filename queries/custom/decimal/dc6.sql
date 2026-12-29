SELECT CASE WHEN amount < CAST(100.00 AS DECIMAL(18, 2)) THEN 'a-micro'
            WHEN amount < CAST(1000.00 AS DECIMAL(18, 2)) THEN 'b-small'
            WHEN amount < CAST(9000.00 AS DECIMAL(18, 2)) THEN 'c-medium'
            WHEN amount < CAST(10000.00 AS DECIMAL(18, 2)) THEN 'd-near-threshold'
            ELSE 'e-large' END AS band,
       count(*) AS transfers, sum(CAST(amount * 100 AS BIGINT)) AS cents
FROM Account_Transfer_Account
GROUP BY band
ORDER BY band;
