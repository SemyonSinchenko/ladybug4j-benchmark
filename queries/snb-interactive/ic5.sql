-- IC5. New groups
WITH k AS (SELECT src AS a, dst AS b FROM Person_KNOWS_Person
           UNION ALL SELECT dst, src FROM Person_KNOWS_Person),
other AS (
    SELECT DISTINCT f FROM (
        SELECT k1.b AS f FROM k k1 WHERE k1.a = $personId
        UNION ALL
        SELECT k2.b FROM k k1 JOIN k k2 ON k2.a = k1.b WHERE k1.a = $personId)
    WHERE f <> $personId),
membership AS (
    SELECT hm.src AS forum, hm.dst AS person
    FROM Forum_HAS_MEMBER_Person hm JOIN other ON other.f = hm.dst
    WHERE hm.creationDate > $minDate),
posts AS (
    SELECT co.src AS forum, pc.dst AS person
    FROM Forum_CONTAINER_OF_Post co JOIN Post_HAS_CREATOR_Person pc ON pc.src = co.dst),
cnt AS (
    SELECT m.forum,
           (SELECT count(*) FROM posts
            WHERE posts.forum = m.forum
              AND posts.person IN (SELECT person FROM membership m2 WHERE m2.forum = m.forum)) AS postCount
    FROM (SELECT DISTINCT forum FROM membership) m)
SELECT f.title AS forumName, postCount
FROM cnt JOIN Forum f ON f.id = cnt.forum
ORDER BY postCount DESC, f.id ASC
LIMIT 20;
