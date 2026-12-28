-- Q14. International dialog
WITH persons1 AS (
    SELECT pl.src AS personId, ci.id AS cityId, ci.name AS cityName
    FROM Country co
    JOIN City_IS_PART_OF_Country cc ON cc.dst = co.id
    JOIN City ci ON ci.id = cc.src
    JOIN Person_IS_LOCATED_IN_City pl ON pl.dst = ci.id
    WHERE co.name = $country1
), persons2 AS (
    SELECT pl.src AS personId, cc.src AS cityId
    FROM Country co
    JOIN City_IS_PART_OF_Country cc ON cc.dst = co.id
    JOIN Person_IS_LOCATED_IN_City pl ON pl.dst = cc.src
    WHERE co.name = $country2
), knows AS (
    SELECT src AS a, dst AS b FROM Person_KNOWS_Person
    UNION ALL
    SELECT dst AS a, src AS b FROM Person_KNOWS_Person
), pairs AS (
    -- city1 <> city2: the reference's single MATCH cannot use one IS_PART_OF edge twice
    SELECT p1.personId AS person1Id, p2.personId AS person2Id, p1.cityId, p1.cityName
    FROM persons1 p1
    JOIN knows k ON k.a = p1.personId
    JOIN persons2 p2 ON p2.personId = k.b
    WHERE p1.cityId <> p2.cityId
), scored AS (
    SELECT
        p.*,
        CASE WHEN EXISTS (
            SELECT 1 FROM Comment_HAS_CREATOR_Person c1
            JOIN Comment_REPLY_OF_Message r ON r.src = c1.src
            JOIN Message_HAS_CREATOR_Person c2 ON c2.src = r.dst
            WHERE c1.dst = p.person1Id AND c2.dst = p.person2Id) THEN 4 ELSE 0 END
      + CASE WHEN EXISTS (
            SELECT 1 FROM Message_HAS_CREATOR_Person c1
            JOIN Comment_REPLY_OF_Message r ON r.dst = c1.src
            JOIN Comment_HAS_CREATOR_Person c2 ON c2.src = r.src
            WHERE c1.dst = p.person1Id AND c2.dst = p.person2Id) THEN 1 ELSE 0 END
      + CASE WHEN EXISTS (
            SELECT 1 FROM Person_LIKES_Message l
            JOIN Message_HAS_CREATOR_Person c ON c.src = l.dst
            WHERE l.src = p.person1Id AND c.dst = p.person2Id) THEN 10 ELSE 0 END
      + CASE WHEN EXISTS (
            SELECT 1 FROM Person_LIKES_Message l
            JOIN Message_HAS_CREATOR_Person c ON c.src = l.dst
            WHERE l.src = p.person2Id AND c.dst = p.person1Id) THEN 1 ELSE 0 END
        AS score
    FROM pairs p
), top AS (
    SELECT *, row_number() OVER (
        PARTITION BY cityId ORDER BY score DESC, person1Id ASC, person2Id ASC) AS rn
    FROM scored
)
SELECT
    person1Id AS "top.person1Id",
    person2Id AS "top.person2Id",
    cityName AS "city1.name",
    score AS "top.score"
FROM top
WHERE rn = 1
ORDER BY score DESC, person1Id ASC, person2Id ASC
LIMIT 100;
