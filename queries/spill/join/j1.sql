WITH k AS (
    SELECT src, dst FROM Person_KNOWS_Person
    UNION ALL SELECT dst AS src, src AS dst FROM Person_KNOWS_Person
),
t AS (
    SELECT i.src AS a, ht.src AS m, count(*) AS tags
    FROM Person_HAS_INTEREST_Tag i JOIN Comment_HAS_TAG_Tag ht ON ht.dst = i.dst
    GROUP BY i.src, ht.src
),
f AS (
    SELECT k.src AS a, l.dst AS m
    FROM k JOIN Person_LIKES_Comment l ON l.src = k.dst
)
SELECT count(*) AS likes, sum(t.tags) AS weighted, sum(c.length) AS likedLength
FROM t
JOIN f ON f.a = t.a AND f.m = t.m
JOIN Comment c ON c.id = t.m;
