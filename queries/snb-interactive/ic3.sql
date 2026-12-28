-- IC3. Friends and friends of friends that have been to given countries
WITH k AS (SELECT src AS a, dst AS b FROM Person_KNOWS_Person
           UNION ALL SELECT dst, src FROM Person_KNOWS_Person),
cx AS (SELECT id FROM Country WHERE name = $countryXName),
cy AS (SELECT id FROM Country WHERE name = $countryYName),
friend AS (
    SELECT DISTINCT f FROM (
        SELECT k1.b AS f FROM k k1 WHERE k1.a = $personId
        UNION ALL
        SELECT k2.b FROM k k1 JOIN k k2 ON k2.a = k1.b WHERE k1.a = $personId)
    WHERE f <> $personId),
abroad AS (
    SELECT friend.f
    FROM friend
    JOIN Person_IS_LOCATED_IN_City pl ON pl.src = friend.f
    JOIN City_IS_PART_OF_Country cp ON cp.src = pl.dst
    WHERE cp.dst NOT IN (SELECT id FROM cx) AND cp.dst NOT IN (SELECT id FROM cy)),
cnt AS (
    SELECT abroad.f,
           sum(CASE WHEN ml.dst IN (SELECT id FROM cx) THEN 1 ELSE 0 END) AS xCount,
           sum(CASE WHEN ml.dst IN (SELECT id FROM cy) THEN 1 ELSE 0 END) AS yCount
    FROM abroad
    JOIN Message_HAS_CREATOR_Person mc ON mc.dst = abroad.f
    JOIN Message m ON m.id = mc.src
    JOIN Message_IS_LOCATED_IN_Country ml ON ml.src = m.id
    WHERE m.creationDate >= $startDate AND m.creationDate < $endDate
      AND (ml.dst IN (SELECT id FROM cx) OR ml.dst IN (SELECT id FROM cy))
    GROUP BY abroad.f)
SELECT p.id AS friendId, p.firstName AS friendFirstName, p.lastName AS friendLastName,
       xCount, yCount, xCount + yCount AS xyCount
FROM cnt JOIN Person p ON p.id = cnt.f
WHERE xCount > 0 AND yCount > 0
ORDER BY xyCount DESC, friendId ASC
LIMIT 20;
