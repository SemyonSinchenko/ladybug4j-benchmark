-- Q8. Central person for a tag
WITH tag AS (
    SELECT id FROM Tag WHERE name = $tag
), interest AS (
    SELECT hi.src AS personId, count(*) AS c
    FROM tag JOIN Person_HAS_INTEREST_Tag hi ON hi.dst = tag.id
    GROUP BY ALL
), messages AS (
    SELECT mc.dst AS personId, count(*) AS c
    FROM tag
    JOIN Message_HAS_TAG_Tag mt ON mt.dst = tag.id
    JOIN Message m ON m.id = mt.src
    JOIN Message_HAS_CREATOR_Person mc ON mc.src = m.id
    WHERE $startDate < m.creationDate AND m.creationDate < $endDate
    GROUP BY ALL
), score AS (
    SELECT personId, 100 * coalesce(i.c, 0) + coalesce(m.c, 0) AS score
    FROM interest i FULL OUTER JOIN messages m USING (personId)
), knows AS (
    SELECT src AS a, dst AS b FROM Person_KNOWS_Person
    UNION ALL
    SELECT dst AS a, src AS b FROM Person_KNOWS_Person
)
SELECT
    s.personId AS "person.id",
    s.score AS score,
    coalesce(sum(f.score), 0) AS friendsScore
FROM score s
LEFT JOIN knows k ON k.a = s.personId
LEFT JOIN score f ON f.personId = k.b
GROUP BY s.personId, s.score
ORDER BY s.score + friendsScore DESC, s.personId ASC
LIMIT 100;
