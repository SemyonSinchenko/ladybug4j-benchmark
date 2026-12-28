SELECT count(*) AS pairs
FROM Account_Transfer_Account t1 JOIN Account_Transfer_Account t2 ON t2.src = t1.dst
WHERE t2.amount < t1.amount AND t2.amount * 1.1::DOUBLE >= t1.amount
