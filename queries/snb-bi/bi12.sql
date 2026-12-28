-- Q12. How many persons have a given number of posts
WITH RECURSIVE thread(messageId) AS (
    SELECT id FROM Post WHERE list_contains($languages, language)
    UNION ALL
    SELECT r.src
    FROM thread t
    JOIN Comment_REPLY_OF_Message r ON r.dst = t.messageId
), message_counts AS (
    SELECT mc.dst AS personId, count(*) AS messageCount
    FROM thread t
    JOIN Message m ON m.id = t.messageId
    JOIN Message_HAS_CREATOR_Person mc ON mc.src = m.id
    WHERE m.content IS NOT NULL
      AND m.length < $lengthThreshold
      AND m.creationDate > $startDate
    GROUP BY ALL
)
SELECT coalesce(c.messageCount, 0) AS messageCount, count(*) AS personCount
FROM Person p
LEFT JOIN message_counts c ON c.personId = p.id
GROUP BY ALL
ORDER BY personCount DESC, messageCount DESC;
