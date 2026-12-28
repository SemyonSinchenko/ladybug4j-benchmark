-- IC7. Recent likers
WITH msg AS (
    SELECT id, coalesce(content, imageFile) AS content, creationDate FROM Post
    UNION ALL SELECT id, content, creationDate FROM Comment),
likes AS (
    SELECT l.src AS liker, m.id AS messageId, m.content, m.creationDate AS messageDate,
           l.creationDate AS likeTime,
           row_number() OVER (PARTITION BY l.src ORDER BY l.creationDate DESC, m.id ASC) AS rn
    FROM Message_HAS_CREATOR_Person mc
    JOIN msg m ON m.id = mc.src
    JOIN Person_LIKES_Message l ON l.dst = m.id
    WHERE mc.dst = $personId)
SELECT
    p.id AS personId,
    p.firstName AS personFirstName,
    p.lastName AS personLastName,
    likes.likeTime AS likeCreationDate,
    likes.messageId AS commentOrPostId,
    likes.content AS commentOrPostContent,
    CAST(trunc(floor((epoch_ms(likes.likeTime) - epoch_ms(likes.messageDate)) / 1000.0) / 60.0) AS BIGINT) AS minutesLatency,
    NOT EXISTS (
        SELECT 1 FROM Person_KNOWS_Person k
        WHERE (k.src = likes.liker AND k.dst = $personId) OR (k.dst = likes.liker AND k.src = $personId)) AS isNew
FROM likes JOIN Person p ON p.id = likes.liker
WHERE likes.rn = 1
ORDER BY likeCreationDate DESC, personId ASC
LIMIT 20;
