// NeuG 0.4.1 has no coalesce(): coalesce(a, b) is written as CASE WHEN a IS NULL THEN b ELSE a END
// IS4. Content of a message
/*
:params { messageId: 206158431836 }
*/
MATCH (m:Post:Comment {id: $messageId })
RETURN
    m.creationDate as messageCreationDate,
    CASE WHEN m.content IS NULL THEN m.imageFile ELSE m.content END as messageContent
