-- Q6. Most authoritative users on a given topic
WITH message1 AS (
    SELECT mc.dst AS person1Id, mt.src AS messageId
    FROM Tag t
    JOIN Message_HAS_TAG_Tag mt ON mt.dst = t.id
    JOIN Message_HAS_CREATOR_Person mc ON mc.src = mt.src
    WHERE t.name = $tag
), person2 AS (
    SELECT DISTINCT m1.person1Id, l.src AS person2Id
    FROM message1 m1
    JOIN Person_LIKES_Message l ON l.dst = m1.messageId
), likes AS (
    -- each LIKES edge (person3 -> message2) counted once per person1
    SELECT DISTINCT p2.person1Id, l2.src AS person3Id, l2.dst AS message2Id
    FROM person2 p2
    JOIN Message_HAS_CREATOR_Person mc2 ON mc2.dst = p2.person2Id
    JOIN Person_LIKES_Message l2 ON l2.dst = mc2.src
), scores AS (
    SELECT person1Id, count(*) AS authorityScore FROM likes GROUP BY person1Id
)
SELECT p.person1Id AS "person1.id", coalesce(s.authorityScore, 0) AS authorityScore
FROM (SELECT DISTINCT person1Id FROM message1) p
LEFT JOIN scores s ON s.person1Id = p.person1Id
ORDER BY authorityScore DESC, p.person1Id ASC
LIMIT 100;
