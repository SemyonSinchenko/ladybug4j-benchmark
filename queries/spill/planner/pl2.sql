WITH k AS (
    SELECT src, dst FROM Person_KNOWS_Person
    UNION ALL SELECT dst AS src, src AS dst FROM Person_KNOWS_Person
),
e AS (
    SELECT k1.src AS aid, count(*) AS n
    FROM k k1 JOIN k k2 ON k2.src = k1.dst
    WHERE k1.src <> k2.dst
    GROUP BY k1.src
),
c AS (
    SELECT coalesce(e.n, 0) AS paths FROM Person a LEFT JOIN e ON e.aid = a.id
)
SELECT count(*) AS persons, sum(CASE WHEN paths = 0 THEN 1 ELSE 0 END) AS isolated,
       sum(paths) AS totalPaths, max(paths) AS maxPaths
FROM c;
