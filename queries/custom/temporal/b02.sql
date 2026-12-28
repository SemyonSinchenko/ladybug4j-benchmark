SELECT count(DISTINCT account) AS accounts
FROM (
  SELECT t1.dst AS account, t1.ts AS opened, count(DISTINCT t2.src) AS followers
  FROM Account_Transfer_Account t1 JOIN Account_Transfer_Account t2 ON t2.dst = t1.dst
  WHERE t2.src <> t1.src AND t2.ts >= t1.ts AND t2.ts - t1.ts < INTERVAL 1 HOUR
  GROUP BY t1.dst, t1.ts
  HAVING count(DISTINCT t2.src) >= 19
)
