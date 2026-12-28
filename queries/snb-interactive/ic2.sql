-- IC2. Recent messages by your friends
WITH friend AS (
    SELECT dst AS id FROM Person_KNOWS_Person WHERE src = $personId
    UNION ALL SELECT src FROM Person_KNOWS_Person WHERE dst = $personId),
msg AS (
    SELECT id, coalesce(content, imageFile) AS content, creationDate FROM Post
    UNION ALL SELECT id, content, creationDate FROM Comment)
SELECT
    p.id AS personId,
    p.firstName AS personFirstName,
    p.lastName AS personLastName,
    m.id AS postOrCommentId,
    m.content AS postOrCommentContent,
    m.creationDate AS postOrCommentCreationDate
FROM friend
JOIN Person p ON p.id = friend.id
JOIN Message_HAS_CREATOR_Person mc ON mc.dst = friend.id
JOIN msg m ON m.id = mc.src
WHERE m.creationDate < $maxDate
ORDER BY postOrCommentCreationDate DESC, postOrCommentId ASC
LIMIT 20;
