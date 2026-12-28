WITH k AS (
    SELECT src, dst FROM Person_KNOWS_Person
    UNION ALL SELECT dst AS src, src AS dst FROM Person_KNOWS_Person
),
g AS (
    SELECT k.src AS a, t.dst AS tag, count(*) AS n
    FROM k
    JOIN Message_HAS_CREATOR_Person h ON h.dst = k.dst
    JOIN Message_HAS_TAG_Tag t ON t.src = h.src
    GROUP BY k.src, t.dst
)
SELECT count(*) AS groups, sum(n) AS paths, max(n) AS maxPaths,
       sum(CASE WHEN n = 1 THEN 1 ELSE 0 END) AS singles
FROM g;
