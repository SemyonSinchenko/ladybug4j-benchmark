-- IC1. Transitive friends with certain name (adapted from LDBC SNB Interactive v2 postgres/ic1)
WITH k AS (SELECT src AS a, dst AS b FROM Person_KNOWS_Person
           UNION ALL SELECT dst, src FROM Person_KNOWS_Person),
d1 AS (SELECT DISTINCT b AS id FROM k WHERE a = $personId),
d2 AS (SELECT DISTINCT k.b AS id FROM d1 JOIN k ON k.a = d1.id),
d3 AS (SELECT DISTINCT k.b AS id FROM d2 JOIN k ON k.a = d2.id),
dist AS (
    SELECT id, min(d) AS d
    FROM (SELECT id, 1 AS d FROM d1 UNION ALL SELECT id, 2 FROM d2 UNION ALL SELECT id, 3 FROM d3)
    WHERE id <> $personId
    GROUP BY id),
friend AS (
    SELECT p.*, dist.d
    FROM dist JOIN Person p ON p.id = dist.id
    WHERE p.firstName = $firstName
    ORDER BY dist.d, p.lastName, p.id
    LIMIT 20)
SELECT
    f.id AS friendId,
    f.lastName AS friendLastName,
    f.d AS distanceFromPerson,
    f.birthday AS friendBirthday,
    f.creationDate AS friendCreationDate,
    f.gender AS friendGender,
    f.browserUsed AS friendBrowserUsed,
    f.locationIP AS friendLocationIp,
    f.email AS friendEmails,
    f.speaks AS friendLanguages,
    city.name AS friendCityName,
    coalesce((
        SELECT list_sort(list([u.name, CAST(s.classYear AS VARCHAR), uc.name]))
        FROM Person_STUDY_AT_University s
        JOIN University u ON u.id = s.dst
        JOIN University_IS_LOCATED_IN_City ul ON ul.src = u.id
        JOIN City uc ON uc.id = ul.dst
        WHERE s.src = f.id), CAST([] AS VARCHAR[][])) AS friendUniversities,
    coalesce((
        SELECT list_sort(list([c.name, CAST(w.workFrom AS VARCHAR), cc.name]))
        FROM Person_WORK_AT_Company w
        JOIN Company c ON c.id = w.dst
        JOIN Company_IS_LOCATED_IN_Country cl ON cl.src = c.id
        JOIN Country cc ON cc.id = cl.dst
        WHERE w.src = f.id), CAST([] AS VARCHAR[][])) AS friendCompanies
FROM friend f
JOIN Person_IS_LOCATED_IN_City pl ON pl.src = f.id
JOIN City city ON city.id = pl.dst
ORDER BY distanceFromPerson, friendLastName, friendId
LIMIT 20;
