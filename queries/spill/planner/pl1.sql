WITH k AS (
    SELECT src, dst FROM Person_KNOWS_Person
    UNION ALL SELECT dst AS src, src AS dst FROM Person_KNOWS_Person
),
e AS (
    SELECT k.src AS pid, count(*) AS n
    FROM k JOIN Message_HAS_CREATOR_Person h ON h.dst = k.dst
    GROUP BY k.src
),
c AS (
    SELECT coalesce(e.n, 0) AS n FROM Person p LEFT JOIN e ON e.pid = p.id
)
SELECT CASE WHEN n = 0 THEN 0
            WHEN n < 10 THEN 1
            WHEN n < 100 THEN 2
            WHEN n < 1000 THEN 3
            WHEN n < 10000 THEN 4
            WHEN n < 100000 THEN 5
            ELSE 6 END AS bucket,
       count(*) AS persons, sum(n) AS messages, max(n) AS maxMessages
FROM c
GROUP BY bucket
ORDER BY bucket;
