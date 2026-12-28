-- Q10. Experts in social circle
-- KNOWS distances by breadth-first recursion (up to maxPathDistance hops)
WITH RECURSIVE knows AS (
    SELECT src AS a, dst AS b FROM Person_KNOWS_Person
    UNION ALL
    SELECT dst AS a, src AS b FROM Person_KNOWS_Person
), reach(personId, distance) AS (
    SELECT $personId::BIGINT, 0
    UNION
    SELECT k.b, r.distance + 1
    FROM reach r
    JOIN knows k ON k.a = r.personId
    WHERE r.distance < $maxPathDistance
), candidates AS (
    SELECT personId
    FROM reach
    GROUP BY personId
    HAVING min(distance) BETWEEN $minPathDistance AND $maxPathDistance
)
SELECT
    c.personId AS "expertCandidatePerson.id",
    tag.name AS "tag.name",
    count(DISTINCT mc.src) AS messageCount
FROM candidates c
JOIN Person_IS_LOCATED_IN_City pl ON pl.src = c.personId
JOIN City_IS_PART_OF_Country cc ON cc.src = pl.dst
JOIN Country co ON co.id = cc.dst
JOIN Message_HAS_CREATOR_Person mc ON mc.dst = c.personId
JOIN Message_HAS_TAG_Tag mt ON mt.src = mc.src
JOIN Tag tag ON tag.id = mt.dst
WHERE co.name = $country
  AND EXISTS (
    SELECT 1
    FROM Message_HAS_TAG_Tag x
    JOIN Tag_HAS_TYPE_TagClass ht ON ht.src = x.dst
    JOIN TagClass tc ON tc.id = ht.dst
    WHERE x.src = mc.src AND tc.name = $tagClass
  )
GROUP BY ALL
ORDER BY messageCount DESC, tag.name ASC, c.personId ASC
LIMIT 100;
