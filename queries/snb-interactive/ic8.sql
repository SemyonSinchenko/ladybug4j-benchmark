-- IC8. Recent replies
SELECT
    p.id AS personId,
    p.firstName AS personFirstName,
    p.lastName AS personLastName,
    c.creationDate AS commentCreationDate,
    c.id AS commentId,
    c.content AS commentContent
FROM Message_HAS_CREATOR_Person mc
JOIN Comment_REPLY_OF_Message r ON r.dst = mc.src
JOIN Comment c ON c.id = r.src
JOIN Comment_HAS_CREATOR_Person cc ON cc.src = c.id
JOIN Person p ON p.id = cc.dst
WHERE mc.dst = $personId
ORDER BY commentCreationDate DESC, commentId ASC
LIMIT 20;
