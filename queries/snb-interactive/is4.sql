-- IS4. Content of a message
SELECT creationDate AS messageCreationDate, coalesce(content, imageFile) AS messageContent
FROM Post WHERE id = $messageId
UNION ALL
SELECT creationDate, content FROM Comment WHERE id = $messageId;
