SELECT count(DISTINCT src) AS accounts, count(*) AS transfers
FROM Account_Transfer_Account
WHERE ts >= TIMESTAMP '2024-10-01 00:00:00' AND ts < TIMESTAMP '2024-10-19 00:00:00'
