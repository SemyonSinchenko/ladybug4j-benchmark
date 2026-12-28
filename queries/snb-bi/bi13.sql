-- Q13. Zombies in a country
WITH candidates AS (
    SELECT p.id, p.creationDate
    FROM Country co
    JOIN City_IS_PART_OF_Country cc ON cc.dst = co.id
    JOIN Person_IS_LOCATED_IN_City pl ON pl.dst = cc.src
    JOIN Person p ON p.id = pl.src
    WHERE co.name = $country AND p.creationDate < $endDate
), zombies AS (
    SELECT z.id
    FROM candidates z
    LEFT JOIN Message_HAS_CREATOR_Person mc ON mc.dst = z.id
    LEFT JOIN Message m ON m.id = mc.src AND m.creationDate < $endDate
    GROUP BY z.id, z.creationDate
    -- integer division, as in the Cypher reference
    HAVING count(m.id) // (12 * (year($endDate) - year(z.creationDate))
                          + (month($endDate) - month(z.creationDate)) + 1) < 1
), likes AS (
    SELECT z.id AS zombieId, l.src AS likerId
    FROM zombies z
    JOIN Message_HAS_CREATOR_Person mc ON mc.dst = z.id
    JOIN Person_LIKES_Message l ON l.dst = mc.src
), counts AS (
    SELECT
        z.id,
        count(*) FILTER (WHERE l.likerId IN (SELECT id FROM zombies)) AS zombieLikeCount,
        count(*) FILTER (WHERE p.creationDate < $endDate) AS totalLikeCount
    FROM zombies z
    LEFT JOIN likes l ON l.zombieId = z.id
    LEFT JOIN Person p ON p.id = l.likerId
    GROUP BY z.id
)
SELECT
    id AS "zombie.id",
    zombieLikeCount,
    totalLikeCount,
    CASE totalLikeCount WHEN 0 THEN 0.0 ELSE zombieLikeCount / totalLikeCount::DOUBLE END AS zombieScore
FROM counts
ORDER BY zombieScore DESC, id ASC
LIMIT 100;
