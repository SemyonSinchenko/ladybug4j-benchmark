-- IC6. Tag co-occurrence
WITH k AS (SELECT src AS a, dst AS b FROM Person_KNOWS_Person
           UNION ALL SELECT dst, src FROM Person_KNOWS_Person),
friend AS (
    SELECT DISTINCT f FROM (
        SELECT k1.b AS f FROM k k1 WHERE k1.a = $personId
        UNION ALL
        SELECT k2.b FROM k k1 JOIN k k2 ON k2.a = k1.b WHERE k1.a = $personId)
    WHERE f <> $personId),
knownTag AS (SELECT id FROM Tag WHERE name = $tagName)
SELECT t.name AS tagName, count(*) AS postCount
FROM friend
JOIN Post_HAS_CREATOR_Person pc ON pc.dst = friend.f
JOIN Post_HAS_TAG_Tag h1 ON h1.src = pc.src
JOIN knownTag kt ON kt.id = h1.dst
JOIN Post_HAS_TAG_Tag h2 ON h2.src = pc.src AND h2.dst <> kt.id
JOIN Tag t ON t.id = h2.dst
GROUP BY t.name
ORDER BY postCount DESC, tagName ASC
LIMIT 10;
