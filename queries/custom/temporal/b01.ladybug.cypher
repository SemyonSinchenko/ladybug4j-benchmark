MATCH (a:Account)-[t1:Transfer]->(b:Account)-[t2:Transfer]->(c:Account)
WHERE t2.ts > t1.ts AND t2.ts - t1.ts < INTERVAL('6 hours')
  AND t2.amount < t1.amount AND t2.amount * 1.1 >= t1.amount
RETURN count(*) AS pairs
