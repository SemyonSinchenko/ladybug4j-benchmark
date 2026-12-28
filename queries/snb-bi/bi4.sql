-- Q4. Top message creators in a country
-- top forums: per (country, forum) member counts; a forum's rank is its best country count
WITH RECURSIVE forum_country AS (
    SELECT hm.src AS forumId, cc.dst AS countryId, count(*) AS numberOfMembers
    FROM Forum f
    JOIN Forum_HAS_MEMBER_Person hm ON hm.src = f.id
    JOIN Person_IS_LOCATED_IN_City pl ON pl.src = hm.dst
    JOIN City_IS_PART_OF_Country cc ON cc.src = pl.dst
    WHERE f.creationDate > $date
    GROUP BY ALL
), top_forums AS (
    SELECT forumId, max(numberOfMembers) AS numberOfMembers
    FROM forum_country
    GROUP BY forumId
    ORDER BY numberOfMembers DESC, forumId ASC
    LIMIT 100
), members AS (
    SELECT DISTINCT hm.dst AS personId
    FROM top_forums tf
    JOIN Forum_HAS_MEMBER_Person hm ON hm.src = tf.forumId
), thread(messageId) AS (
    SELECT fp.dst
    FROM top_forums tf
    JOIN Forum_CONTAINER_OF_Post fp ON fp.src = tf.forumId
    UNION ALL
    SELECT r.src
    FROM thread t
    JOIN Comment_REPLY_OF_Message r ON r.dst = t.messageId
), message_counts AS (
    SELECT mc.dst AS personId, count(DISTINCT t.messageId) AS messageCount
    FROM thread t
    JOIN Message_HAS_CREATOR_Person mc ON mc.src = t.messageId
    GROUP BY ALL
)
SELECT
    p.id AS personId,
    p.firstName AS personFirstName,
    p.lastName AS personLastName,
    p.creationDate AS personCreationDate,
    coalesce(c.messageCount, 0) AS messageCount
FROM members m
JOIN Person p ON p.id = m.personId
LEFT JOIN message_counts c ON c.personId = p.id
ORDER BY messageCount DESC, p.id ASC
LIMIT 100;
