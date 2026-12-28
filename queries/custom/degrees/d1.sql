WITH deg AS (
    SELECT p.id, count(k.src) AS degree
    FROM Person p
    LEFT JOIN (SELECT src, dst FROM Person_KNOWS_Person
               UNION ALL SELECT dst AS src, src AS dst FROM Person_KNOWS_Person) k ON k.src = p.id
    GROUP BY p.id
)
SELECT degree // 10 AS bucket, count(*) AS persons
FROM deg
GROUP BY bucket
ORDER BY bucket;
