-- IC10. Friend recommendation
WITH k AS (SELECT src AS a, dst AS b FROM Person_KNOWS_Person
           UNION ALL SELECT dst, src FROM Person_KNOWS_Person),
direct AS (SELECT b AS id FROM k WHERE a = $personId),
fof AS (
    SELECT DISTINCT k2.b AS id
    FROM k k1 JOIN k k2 ON k2.a = k1.b
    WHERE k1.a = $personId AND k2.b <> $personId
      AND k2.b NOT IN (SELECT id FROM direct)),
cand AS (
    SELECT p.id, p.firstName, p.lastName, p.gender, city.name AS cityName
    FROM fof
    JOIN Person p ON p.id = fof.id
    JOIN Person_IS_LOCATED_IN_City pl ON pl.src = p.id
    JOIN City city ON city.id = pl.dst
    WHERE (month(p.birthday) = $month AND day(p.birthday) >= 21)
       OR (month(p.birthday) = ($month % 12) + 1 AND day(p.birthday) < 22)),
interest AS (SELECT dst AS tag FROM Person_HAS_INTEREST_Tag WHERE src = $personId),
posts AS (
    SELECT cand.id AS person, pc.src AS post,
           EXISTS (SELECT 1 FROM Post_HAS_TAG_Tag ht
                   WHERE ht.src = pc.src AND ht.dst IN (SELECT tag FROM interest)) AS common
    FROM cand JOIN Post_HAS_CREATOR_Person pc ON pc.dst = cand.id),
score AS (
    SELECT cand.id,
           count(posts.post) AS postCount,
           count(posts.post) FILTER (WHERE posts.common) AS commonPostCount
    FROM cand LEFT JOIN posts ON posts.person = cand.id
    GROUP BY cand.id)
SELECT
    cand.id AS personId,
    cand.firstName AS personFirstName,
    cand.lastName AS personLastName,
    commonPostCount - (postCount - commonPostCount) AS commonInterestScore,
    cand.gender AS personGender,
    cand.cityName AS personCityName
FROM cand JOIN score ON score.id = cand.id
ORDER BY commonInterestScore DESC, personId ASC
LIMIT 10;
