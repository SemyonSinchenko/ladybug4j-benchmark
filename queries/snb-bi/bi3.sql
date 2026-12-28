-- Q3. Popular topics in a country
WITH RECURSIVE forums AS (
    SELECT f.id, f.title, f.creationDate, p.id AS personId
    FROM Country co
    JOIN City_IS_PART_OF_Country cc ON cc.dst = co.id
    JOIN Person_IS_LOCATED_IN_City pl ON pl.dst = cc.src
    JOIN Person p ON p.id = pl.src
    JOIN Forum_HAS_MODERATOR_Person fm ON fm.dst = p.id
    JOIN Forum f ON f.id = fm.src
    WHERE co.name = $country
), thread(forumId, messageId) AS (
    SELECT fp.src, fp.dst
    FROM Forum_CONTAINER_OF_Post fp
    WHERE fp.src IN (SELECT id FROM forums)
    UNION ALL
    SELECT t.forumId, r.src
    FROM thread t
    JOIN Comment_REPLY_OF_Message r ON r.dst = t.messageId
)
SELECT
    f.id AS "forum.id",
    f.title AS "forum.title",
    f.creationDate AS "forum.creationDate",
    f.personId AS "person.id",
    count(DISTINCT t.messageId) AS messageCount
FROM forums f
JOIN thread t ON t.forumId = f.id
WHERE EXISTS (
    SELECT 1
    FROM Message_HAS_TAG_Tag mt
    JOIN Tag_HAS_TYPE_TagClass ht ON ht.src = mt.dst
    JOIN TagClass tc ON tc.id = ht.dst
    WHERE mt.src = t.messageId AND tc.name = $tagClass
)
GROUP BY ALL
ORDER BY messageCount DESC, f.id ASC
LIMIT 20;
