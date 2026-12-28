-- IS5. Creator of a message
SELECT p.id AS personId, p.firstName AS firstName, p.lastName AS lastName
FROM Message_HAS_CREATOR_Person mc JOIN Person p ON p.id = mc.dst
WHERE mc.src = $messageId;
