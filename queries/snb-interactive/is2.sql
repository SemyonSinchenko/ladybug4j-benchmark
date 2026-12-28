-- IS2. Recent messages of a person (root Post via the REPLY_OF chain)
WITH RECURSIVE
msg AS (
    SELECT id, coalesce(imageFile, content) AS content, creationDate FROM Post
    UNION ALL SELECT id, content, creationDate FROM Comment),
recent AS (
    SELECT m.id, m.content, m.creationDate
    FROM Message_HAS_CREATOR_Person mc JOIN msg m ON m.id = mc.src
    WHERE mc.dst = $personId
    ORDER BY m.creationDate DESC, m.id ASC
    LIMIT 10),
chain(start, cur) AS (
    SELECT id, id FROM recent
    UNION ALL
    SELECT chain.start, r.dst FROM chain JOIN Message_REPLY_OF_Message r ON r.src = chain.cur)
SELECT
    recent.id AS messageId,
    recent.content AS messageContent,
    recent.creationDate AS messageCreationDate,
    post.id AS postId,
    p.id AS personId,
    p.firstName AS personFirstName,
    p.lastName AS personLastName
FROM recent
JOIN chain ON chain.start = recent.id
JOIN Post post ON post.id = chain.cur
JOIN Post_HAS_CREATOR_Person pc ON pc.src = post.id
JOIN Person p ON p.id = pc.dst
ORDER BY messageCreationDate DESC, messageId ASC;
