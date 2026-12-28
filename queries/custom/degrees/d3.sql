WITH d AS (
    SELECT 'Post<-LIKES' AS degreeOf, n.id, count(e.src) AS d
    FROM Post n LEFT JOIN Person_LIKES_Post e ON e.dst = n.id GROUP BY n.id
    UNION ALL
    SELECT 'Comment<-LIKES', n.id, count(e.src)
    FROM Comment n LEFT JOIN Person_LIKES_Comment e ON e.dst = n.id GROUP BY n.id
    UNION ALL
    SELECT 'Forum-HAS_MEMBER->', n.id, count(e.dst)
    FROM Forum n LEFT JOIN Forum_HAS_MEMBER_Person e ON e.src = n.id GROUP BY n.id
    UNION ALL
    SELECT 'Tag<-HAS_INTEREST', n.id, count(e.src)
    FROM Tag n LEFT JOIN Person_HAS_INTEREST_Tag e ON e.dst = n.id GROUP BY n.id
    UNION ALL
    SELECT 'Person-KNOWS-', n.id, count(e.src)
    FROM Person n
    LEFT JOIN (SELECT src, dst FROM Person_KNOWS_Person
               UNION ALL SELECT dst, src FROM Person_KNOWS_Person) e ON e.src = n.id
    GROUP BY n.id
)
SELECT degreeOf, count(*) AS nodes, avg(d) AS avgDegree, max(d) AS maxDegree
FROM d GROUP BY degreeOf;
