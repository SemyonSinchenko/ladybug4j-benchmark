-- Q9. Top thread initiators
WITH RECURSIVE thread(postId, messageId) AS (
    SELECT id, id FROM Post WHERE creationDate >= $startDate AND creationDate <= $endDate
    UNION ALL
    SELECT t.postId, r.src
    FROM thread t
    JOIN Comment_REPLY_OF_Message r ON r.dst = t.messageId
)
SELECT
    p.id AS "person.id",
    p.firstName AS "person.firstName",
    p.lastName AS "person.lastName",
    count(DISTINCT t.postId) AS threadCount,
    count(DISTINCT t.messageId) AS messageCount
FROM thread t
JOIN Message m ON m.id = t.messageId
JOIN Post_HAS_CREATOR_Person pc ON pc.src = t.postId
JOIN Person p ON p.id = pc.dst
WHERE m.creationDate >= $startDate AND m.creationDate <= $endDate
GROUP BY ALL
ORDER BY messageCount DESC, p.id ASC
LIMIT 100;
