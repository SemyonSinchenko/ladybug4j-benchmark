-- IS3. Friends of a person
WITH friend AS (
    SELECT dst AS id, creationDate FROM Person_KNOWS_Person WHERE src = $personId
    UNION ALL SELECT src, creationDate FROM Person_KNOWS_Person WHERE dst = $personId)
SELECT
    p.id AS personId,
    p.firstName AS firstName,
    p.lastName AS lastName,
    friend.creationDate AS friendshipCreationDate
FROM friend JOIN Person p ON p.id = friend.id
ORDER BY friendshipCreationDate DESC, personId ASC;
