-- IS7. Replies of a message
WITH author AS (SELECT dst AS id FROM Message_HAS_CREATOR_Person WHERE src = $messageId)
SELECT
    c.id AS commentId,
    c.content AS commentContent,
    c.creationDate AS commentCreationDate,
    p.id AS replyAuthorId,
    p.firstName AS replyAuthorFirstName,
    p.lastName AS replyAuthorLastName,
    EXISTS (
        SELECT 1 FROM Person_KNOWS_Person k, author a
        WHERE (k.src = a.id AND k.dst = p.id) OR (k.dst = a.id AND k.src = p.id)) AS replyAuthorKnowsOriginalMessageAuthor
FROM Comment_REPLY_OF_Message r
JOIN Comment c ON c.id = r.src
JOIN Comment_HAS_CREATOR_Person cc ON cc.src = c.id
JOIN Person p ON p.id = cc.dst
WHERE r.dst = $messageId
ORDER BY commentCreationDate DESC, replyAuthorId ASC;
