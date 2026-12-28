-- Q17. Information propagation analysis
WITH RECURSIVE tag AS (
    SELECT id FROM Tag WHERE name = $tag
), tagged AS (
    SELECT mt.src AS messageId FROM tag JOIN Message_HAS_TAG_Tag mt ON mt.dst = tag.id
), up(messageId, ancestorId) AS (
    SELECT messageId, messageId FROM tagged
    UNION ALL
    SELECT u.messageId, r.dst
    FROM up u
    JOIN Comment_REPLY_OF_Message r ON r.src = u.ancestorId
), tagged_messages AS (
    -- tagged message, its creator, the forum of its thread, its creation date
    SELECT u.messageId, mc.dst AS creatorId, fp.src AS forumId, m.creationDate
    FROM up u
    JOIN Forum_CONTAINER_OF_Post fp ON fp.dst = u.ancestorId
    JOIN Message m ON m.id = u.messageId
    JOIN Message_HAS_CREATOR_Person mc ON mc.src = u.messageId
), tagged_replies AS (
    SELECT r.src AS commentId, r.dst AS message2Id, cc.dst AS person2Id
    FROM tag
    JOIN Comment_HAS_TAG_Tag ct ON ct.dst = tag.id
    JOIN Comment_REPLY_OF_Message r ON r.src = ct.src
    JOIN Comment_HAS_CREATOR_Person cc ON cc.src = r.src
)
SELECT m1.creatorId AS "person1.id", count(DISTINCT m2.messageId) AS messageCount
FROM tagged_messages m1
JOIN Forum_HAS_MEMBER_Person h2 ON h2.src = m1.forumId
JOIN tagged_replies c ON c.person2Id = h2.dst
JOIN tagged_messages m2 ON m2.messageId = c.message2Id
JOIN Forum_HAS_MEMBER_Person h3 ON h3.src = m1.forumId AND h3.dst = m2.creatorId
WHERE c.person2Id <> m2.creatorId
  AND m1.forumId <> m2.forumId
  AND m2.creationDate > m1.creationDate + to_hours($delta)
  AND NOT EXISTS (
    SELECT 1 FROM Forum_HAS_MEMBER_Person h
    WHERE h.src = m2.forumId AND h.dst = m1.creatorId
  )
GROUP BY ALL
ORDER BY messageCount DESC, m1.creatorId ASC
LIMIT 10;
