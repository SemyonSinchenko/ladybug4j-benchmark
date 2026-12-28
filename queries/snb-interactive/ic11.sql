-- IC11. Job referral
WITH k AS (SELECT src AS a, dst AS b FROM Person_KNOWS_Person
           UNION ALL SELECT dst, src FROM Person_KNOWS_Person),
friend AS (
    SELECT DISTINCT f FROM (
        SELECT k1.b AS f FROM k k1 WHERE k1.a = $personId
        UNION ALL
        SELECT k2.b FROM k k1 JOIN k k2 ON k2.a = k1.b WHERE k1.a = $personId)
    WHERE f <> $personId)
SELECT
    p.id AS personId,
    p.firstName AS personFirstName,
    p.lastName AS personLastName,
    c.name AS organizationName,
    w.workFrom AS organizationWorkFromYear
FROM friend
JOIN Person p ON p.id = friend.f
JOIN Person_WORK_AT_Company w ON w.src = friend.f
JOIN Company c ON c.id = w.dst
JOIN Company_IS_LOCATED_IN_Country cl ON cl.src = c.id
JOIN Country co ON co.id = cl.dst
WHERE co.name = $countryName AND w.workFrom < $workFromYear
ORDER BY organizationWorkFromYear ASC, personId ASC, organizationName DESC
LIMIT 10;
