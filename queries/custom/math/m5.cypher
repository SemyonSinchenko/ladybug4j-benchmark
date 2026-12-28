MATCH (a:Account)-[t1:TRANSFER]->(b:Account)-[t2:TRANSFER]->(c:Account)
WHERE a.id <> b.id AND b.id <> c.id
  AND t2.amount >= t1.amount * 0.5 AND t2.amount <= t1.amount * 1.5
RETURN count(*) AS chains,
       sum(t2.amount / t1.amount) AS sumRatio,
       sum(t1.amount * 0.0125 + t2.amount * 0.0125) AS sumFee,
       max(t1.amount - t2.amount) AS maxDrop
