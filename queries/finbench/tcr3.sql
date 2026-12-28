-- BFS over the transfer edges inside the window (USING KEY: one row per reached account).
WITH RECURSIVE t AS (
    SELECT src, dst FROM Account_TRANSFER_Account
    WHERE createTime > $startTime AND createTime < $endTime
), bfs(node, d) USING KEY (node) AS (
    SELECT $id1::BIGINT, 0
    UNION
    SELECT t.dst, min(b.d) + 1
    FROM bfs b JOIN t ON t.src = b.node
    WHERE t.dst NOT IN (SELECT node FROM recurring.bfs)
    GROUP BY t.dst
)
SELECT coalesce((SELECT d FROM bfs WHERE node = $id2 AND d > 0), -1) AS shortestPathLength
FROM Account a WHERE a.id = $id1 AND EXISTS (SELECT 1 FROM Account b WHERE b.id = $id2);
