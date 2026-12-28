WITH t AS (
    SELECT src, dst, createTime AS ts FROM Account_TRANSFER_Account
    WHERE createTime > $startTime AND createTime < $endTime
), p1 AS (
    SELECT [t1.src, t1.dst] AS path, t1.dst AS last, t1.ts
    FROM Person_OWN_Account o JOIN t t1 ON t1.src = o.dst WHERE o.src = $id
), p2 AS (
    SELECT list_append(p1.path, t2.dst) AS path, t2.dst AS last, t2.ts
    FROM p1 JOIN t t2 ON t2.src = p1.last AND t2.ts > p1.ts
), p3 AS (
    SELECT list_append(p2.path, t3.dst) AS path
    FROM p2 JOIN t t3 ON t3.src = p2.last AND t3.ts > p2.ts
), paths AS (
    SELECT path FROM p1 UNION ALL SELECT path FROM p2 UNION ALL SELECT path FROM p3
)
SELECT DISTINCT path, len(path) - 1 AS pathLength
FROM paths
WHERE len(list_distinct(path)) = len(path)
ORDER BY pathLength DESC;
