-- IC9. Recent messages by friends or friends of friends
WITH k AS (SELECT src AS a, dst AS b FROM Person_KNOWS_Person
           UNION ALL SELECT dst, src FROM Person_KNOWS_Person),
friend AS (
    SELECT DISTINCT f FROM (
        SELECT k1.b AS f FROM k k1 WHERE k1.a = $personId
        UNION ALL
        SELECT k2.b FROM k k1 JOIN k k2 ON k2.a = k1.b WHERE k1.a = $personId)
    WHERE f <> $personId),
msg AS (
    SELECT id, coalesce(content, imageFile) AS content, creationDate FROM Post
    UNION ALL SELECT id, content, creationDate FROM Comment)
SELECT
    p.id AS personId,
    p.firstName AS personFirstName,
    p.lastName AS personLastName,
    m.id AS commentOrPostId,
    m.content AS commentOrPostContent,
    m.creationDate AS commentOrPostCreationDate
FROM friend
JOIN Person p ON p.id = friend.f
JOIN Message_HAS_CREATOR_Person mc ON mc.dst = friend.f
JOIN msg m ON m.id = mc.src
WHERE m.creationDate < $maxDate
ORDER BY commentOrPostCreationDate DESC, commentOrPostId ASC
LIMIT 20;
