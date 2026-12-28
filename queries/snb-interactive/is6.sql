-- IS6. Forum of a message (root Post via the REPLY_OF chain)
WITH RECURSIVE chain(cur) AS (
    SELECT CAST($messageId AS BIGINT)
    UNION ALL
    SELECT r.dst FROM chain JOIN Message_REPLY_OF_Message r ON r.src = chain.cur)
SELECT
    f.id AS forumId,
    f.title AS forumTitle,
    mod.id AS moderatorId,
    mod.firstName AS moderatorFirstName,
    mod.lastName AS moderatorLastName
FROM chain
JOIN Post post ON post.id = chain.cur
JOIN Forum_CONTAINER_OF_Post co ON co.dst = post.id
JOIN Forum f ON f.id = co.src
JOIN Forum_HAS_MODERATOR_Person hm ON hm.src = f.id
JOIN Person mod ON mod.id = hm.dst;
