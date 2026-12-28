WITH k AS (
    SELECT src, dst FROM Person_KNOWS_Person
    UNION ALL SELECT dst AS src, src AS dst FROM Person_KNOWS_Person
),
t AS (
    SELECT i.src AS a, ht.src AS m, count(*) AS tags
    FROM Person_HAS_INTEREST_Tag i JOIN Post_HAS_TAG_Tag ht ON ht.dst = i.dst
    GROUP BY i.src, ht.src
),
f AS (
    SELECT k.src AS a, l.dst AS m, count(*) AS likers
    FROM k JOIN Person_LIKES_Post l ON l.src = k.dst
    GROUP BY k.src, l.dst
)
SELECT count(*) AS pairs, sum(t.tags) AS tags, sum(f.likers) AS likers,
       sum(t.tags * f.likers) AS weight
FROM t JOIN f ON f.a = t.a AND f.m = t.m;
