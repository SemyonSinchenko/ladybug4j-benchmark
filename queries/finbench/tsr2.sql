WITH e1 AS (
    SELECT count(*) AS n, sum(amount) AS s, max(amount) AS m FROM Account_TRANSFER_Account
    WHERE src = $id AND createTime > $startTime AND createTime < $endTime
), e2 AS (
    SELECT count(*) AS n, sum(amount) AS s, max(amount) AS m FROM Account_TRANSFER_Account
    WHERE dst = $id AND createTime > $startTime AND createTime < $endTime
)
SELECT CASE WHEN e1.n = 0 THEN 0.0 ELSE round(e1.s, 3) END AS sumEdge1Amount,
       CASE WHEN e1.n = 0 THEN -1.0 ELSE round(e1.m, 3) END AS maxEdge1Amount,
       e1.n AS numEdge1,
       CASE WHEN e2.n = 0 THEN 0.0 ELSE round(e2.s, 3) END AS sumEdge2Amount,
       CASE WHEN e2.n = 0 THEN -1.0 ELSE round(e2.m, 3) END AS maxEdge2Amount,
       e2.n AS numEdge2
FROM Account a, e1, e2
WHERE a.id = $id;
