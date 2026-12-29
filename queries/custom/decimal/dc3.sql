SELECT currency, count(*) AS transfers,
       sum(CAST(amount * CAST(1.0825 AS DECIMAL(5, 4)) * CAST(1000000 AS DECIMAL(7, 0)) AS BIGINT)) AS micros
FROM Account_Transfer_Account
GROUP BY currency
ORDER BY currency;
