-- IC12. Expert search
WITH RECURSIVE ancestors(tagClass, base) AS (
    SELECT id, id FROM TagClass
    UNION
    SELECT a.tagClass, s.dst
    FROM ancestors a JOIN TagClass_IS_SUBCLASS_OF_TagClass s ON s.src = a.base),
tags AS (
    SELECT DISTINCT t.id, t.name
    FROM Tag t
    JOIN Tag_HAS_TYPE_TagClass ht ON ht.src = t.id
    JOIN ancestors a ON a.tagClass = ht.dst
    JOIN TagClass b ON b.id = a.base
    WHERE t.name = $tagClassName OR b.name = $tagClassName),
friend AS (
    SELECT dst AS id FROM Person_KNOWS_Person WHERE src = $personId
    UNION ALL SELECT src FROM Person_KNOWS_Person WHERE dst = $personId)
SELECT
    p.id AS personId,
    p.firstName AS personFirstName,
    p.lastName AS personLastName,
    list_sort(list(DISTINCT tags.name)) AS tagNames,
    count(DISTINCT cc.src) AS replyCount
FROM friend
JOIN Person p ON p.id = friend.id
JOIN Comment_HAS_CREATOR_Person cc ON cc.dst = friend.id
JOIN Comment_REPLY_OF_Post r ON r.src = cc.src
JOIN Post_HAS_TAG_Tag ht ON ht.src = r.dst
JOIN tags ON tags.id = ht.dst
GROUP BY p.id, p.firstName, p.lastName
ORDER BY replyCount DESC, personId ASC
LIMIT 20;
