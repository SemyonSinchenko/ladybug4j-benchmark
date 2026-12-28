SELECT count(*) AS transfers, count(DISTINCT src) AS accounts
FROM Account_Transfer_Account
