SELECT count(*) AS transfers, count(DISTINCT t.src) AS accounts
FROM Account_Transfer_Account t JOIN Account a ON a.id = t.src
WHERE t.ts - a.createdAt < INTERVAL 7 DAY
