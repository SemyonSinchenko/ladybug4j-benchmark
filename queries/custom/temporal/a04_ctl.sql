SELECT src AS account, date_trunc('day', ts) AS day, count(*) AS transfers
FROM Account_Transfer_Account
WHERE amount >= 9000 AND amount < 10000
GROUP BY src, date_trunc('day', ts)
HAVING count(*) >= 5
ORDER BY account, day, transfers
