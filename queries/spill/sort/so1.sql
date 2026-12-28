WITH k AS (
    SELECT src, dst FROM Person_KNOWS_Person
    UNION ALL SELECT dst AS src, src AS dst FROM Person_KNOWS_Person
)
SELECT c.lastName AS cLastName, a.lastName AS aLastName, a.id AS aId, k1.dst AS bId, c.id AS cId
FROM k k1
JOIN k k2 ON k2.src = k1.dst
JOIN Person a ON a.id = k1.src
JOIN Person c ON c.id = k2.dst
WHERE k1.src <> k2.dst
ORDER BY cLastName, aLastName, aId, bId, cId
OFFSET $skip
LIMIT 10;
