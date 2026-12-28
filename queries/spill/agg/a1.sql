WITH l AS (
    SELECT l1.src AS a, l2.src AS c, count(*) AS coLikes
    FROM Person_LIKES_Message l1
    JOIN Person_LIKES_Message l2 ON l2.dst = l1.dst
    WHERE l1.src <> l2.src
    GROUP BY l1.src, l2.src
)
SELECT count(*) AS pairs, sum(coLikes) AS coLikes, max(coLikes) AS maxCoLikes,
       sum(CASE WHEN coLikes = 1 THEN 1 ELSE 0 END) AS singles
FROM l;
