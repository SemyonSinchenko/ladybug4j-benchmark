SELECT src AS account, count(*) AS flagged
FROM Account_Transfer_Account
WHERE CASE WHEN amount >= 9000 AND amount < 10000 THEN 5
           WHEN channel = 'api' THEN 2
           WHEN currency <> 'USD' THEN 1
           ELSE 0 END >= 2
GROUP BY src
ORDER BY account, flagged
