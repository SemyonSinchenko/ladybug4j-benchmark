-- Q5. Most active posters of a given topic
WITH messages AS (
    SELECT mc.dst AS personId, mt.src AS messageId
    FROM Tag t
    JOIN Message_HAS_TAG_Tag mt ON mt.dst = t.id
    JOIN Message_HAS_CREATOR_Person mc ON mc.src = mt.src
    WHERE t.name = $tag
), per_message AS (
    SELECT
        m.personId,
        m.messageId,
        (SELECT count(*) FROM Person_LIKES_Message l WHERE l.dst = m.messageId) AS likeCount,
        (SELECT count(*) FROM Comment_REPLY_OF_Message r WHERE r.dst = m.messageId) AS replyCount
    FROM messages m
)
SELECT
    personId AS "person.id",
    sum(replyCount) AS replyCount,
    sum(likeCount) AS likeCount,
    count(*) AS messageCount,
    count(*) + 2 * sum(replyCount) + 10 * sum(likeCount) AS score
FROM per_message
GROUP BY personId
ORDER BY score DESC, personId ASC
LIMIT 100;
