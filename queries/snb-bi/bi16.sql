-- Q16. Fake news detection
WITH params AS (
    SELECT 'A' AS letter, $tagA AS tagName, $dateA::DATE AS day
    UNION ALL
    SELECT 'B' AS letter, $tagB AS tagName, $dateB::DATE AS day
), messages AS (
    SELECT p.letter, t.id AS tagId, mc.dst AS personId, m.id AS messageId
    FROM params p
    JOIN Tag t ON t.name = p.tagName
    JOIN Message_HAS_TAG_Tag mt ON mt.dst = t.id
    JOIN Message m ON m.id = mt.src AND m.creationDate::DATE = p.day
    JOIN Message_HAS_CREATOR_Person mc ON mc.src = m.id
), knows AS (
    SELECT src AS a, dst AS b FROM Person_KNOWS_Person
    UNION ALL
    SELECT dst AS a, src AS b FROM Person_KNOWS_Person
), per_person AS (
    SELECT letter, tagId, personId, count(DISTINCT messageId) AS cm
    FROM messages
    GROUP BY ALL
), friends AS (
    SELECT p.letter, p.tagId, p.personId, count(DISTINCT f.personId) AS cp2
    FROM per_person p
    JOIN knows k ON k.a = p.personId
    JOIN per_person f ON f.letter = p.letter AND f.tagId = p.tagId AND f.personId = k.b
    GROUP BY ALL
), results AS (
    SELECT p.letter, p.personId, p.cm
    FROM per_person p
    LEFT JOIN friends f USING (letter, tagId, personId)
    WHERE coalesce(f.cp2, 0) <= $maxKnowsLimit
)
SELECT a.personId AS "person1.id", a.cm AS messageCountA, b.cm AS messageCountB
FROM results a
JOIN results b ON b.personId = a.personId AND b.letter = 'B'
WHERE a.letter = 'A'
ORDER BY messageCountA + messageCountB DESC, a.personId ASC
LIMIT 20;
