SELECT sum(CAST(floor(amount) AS BIGINT)) AS sumFloor,
       sum(CAST(ceil(amount) AS BIGINT)) AS sumCeil,
       sum(CAST(abs(amount - CAST(10000.00 AS DECIMAL(18, 2))) * CAST(100 AS DECIMAL(3, 0)) AS BIGINT)) AS sumAbsCents,
       sum(CAST((amount % CAST(100.00 AS DECIMAL(18, 2))) * CAST(100 AS DECIMAL(3, 0)) AS BIGINT)) AS sumModCents
FROM Account_Transfer_Account;
