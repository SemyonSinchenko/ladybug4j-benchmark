WITH k AS (
    SELECT src, dst FROM Person_KNOWS_Person
    UNION ALL SELECT dst AS src, src AS dst FROM Person_KNOWS_Person
)
SELECT p.content AS content, k.src AS personId, p.id AS postId
FROM k
JOIN Post_HAS_CREATOR_Person h ON h.dst = k.dst
JOIN Post p ON p.id = h.src
WHERE p.content IS NOT NULL
ORDER BY content, personId, postId
OFFSET $skip
LIMIT 10;
