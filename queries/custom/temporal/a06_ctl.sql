SELECT src AS account,
       sum(CASE WHEN amount >= 9000 AND amount < 10000 THEN 5
              WHEN channel = 'api' THEN 2
              WHEN currency <> 'USD' THEN 1
              ELSE 0 END) AS score
FROM Account_Transfer_Account
GROUP BY src
HAVING sum(CASE WHEN amount >= 9000 AND amount < 10000 THEN 5
              WHEN channel = 'api' THEN 2
              WHEN currency <> 'USD' THEN 1
              ELSE 0 END) >= 40
ORDER BY score DESC, account
