MATCH (person:Person {id: $personId})<-[:HAS_CREATOR]-(message:Post:Comment)<-[like:LIKES]-(liker:Person)
    WITH liker, person, max(like.creationDate) AS likeTime
    MATCH (person)<-[:HAS_CREATOR]-(message:Post:Comment)<-[like:LIKES]-(liker)
    WHERE like.creationDate = likeTime
    WITH liker, person, likeTime, min(message.id) AS latestMessageId
    MATCH (latestMsg:Post:Comment {id: latestMessageId})
    WITH liker, person, likeTime, latestMsg,
         floor(CAST(to_epoch_ms(likeTime) - to_epoch_ms(latestMsg.creationDate) AS DOUBLE)/1000.0)/60.0 AS latencyMinutes
RETURN
    liker.id AS personId,
    liker.firstName AS personFirstName,
    liker.lastName AS personLastName,
    likeTime AS likeCreationDate,
    latestMsg.id AS commentOrPostId,
    coalesce(latestMsg.content, latestMsg.imageFile) AS commentOrPostContent,
    CAST(CASE WHEN latencyMinutes < 0 THEN ceil(latencyMinutes) ELSE floor(latencyMinutes) END AS INT64) AS minutesLatency,
    NOT EXISTS { MATCH (liker)-[:KNOWS]-(person) } AS isNew
ORDER BY
    likeCreationDate DESC,
    personId ASC
LIMIT 20
