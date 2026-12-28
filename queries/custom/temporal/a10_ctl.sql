SELECT src AS account, count(*) AS flagged
FROM Account_Transfer_Account
WHERE amount >= 9000
GROUP BY src
ORDER BY account, flagged
