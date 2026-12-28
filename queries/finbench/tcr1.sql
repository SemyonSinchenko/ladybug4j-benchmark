WITH t AS (
    SELECT src, dst, createTime AS ts FROM Account_TRANSFER_Account
    WHERE createTime > $startTime AND createTime < $endTime
), reach AS (
    SELECT t1.dst AS other, 1 AS d FROM t t1 WHERE t1.src = $id
    UNION
    SELECT t2.dst, 2 FROM t t1 JOIN t t2 ON t2.src = t1.dst AND t2.ts > t1.ts WHERE t1.src = $id
    UNION
    SELECT t3.dst, 3 FROM t t1 JOIN t t2 ON t2.src = t1.dst AND t2.ts > t1.ts
                           JOIN t t3 ON t3.src = t2.dst AND t3.ts > t2.ts WHERE t1.src = $id
)
SELECT DISTINCT r.other AS otherId, r.d AS accountDistance, m.id AS mediumId, m.mediumType AS mediumType
FROM reach r
JOIN Medium_SIGN_IN_Account s ON s.dst = r.other
JOIN Medium m ON m.id = s.src
WHERE m.isBlocked AND s.createTime > $startTime AND s.createTime < $endTime
ORDER BY accountDistance, otherId, mediumId;
