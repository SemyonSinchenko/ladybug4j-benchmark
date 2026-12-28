-- IC4. New topics
WITH friend AS (
    SELECT dst AS id FROM Person_KNOWS_Person WHERE src = $personId
    UNION ALL SELECT src FROM Person_KNOWS_Person WHERE dst = $personId),
tp AS (
    SELECT DISTINCT ht.dst AS tag, p.id AS post, p.creationDate
    FROM friend
    JOIN Post_HAS_CREATOR_Person pc ON pc.dst = friend.id
    JOIN Post p ON p.id = pc.src
    JOIN Post_HAS_TAG_Tag ht ON ht.src = p.id),
cnt AS (
    SELECT tag,
           sum(CASE WHEN creationDate >= $startDate AND creationDate < $endDate THEN 1 ELSE 0 END) AS postCount,
           sum(CASE WHEN creationDate < $startDate THEN 1 ELSE 0 END) AS inValidPostCount
    FROM tp GROUP BY tag)
SELECT t.name AS tagName, postCount
FROM cnt JOIN Tag t ON t.id = cnt.tag
WHERE postCount > 0 AND inValidPostCount = 0
ORDER BY postCount DESC, tagName ASC
LIMIT 10;
