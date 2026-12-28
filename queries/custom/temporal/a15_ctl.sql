SELECT count(*) AS flagged, count(DISTINCT src) AS accounts, sum(CAST(amount * 100 AS BIGINT)) AS cents
FROM Account_Transfer_Account
