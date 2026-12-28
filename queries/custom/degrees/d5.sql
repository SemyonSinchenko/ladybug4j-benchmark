WITH c AS (SELECT dst AS id, count(*) AS n FROM Message_HAS_CREATOR_Person GROUP BY dst),
     l AS (SELECT src AS id, count(*) AS n FROM Person_LIKES_Message GROUP BY src)
SELECT p.id AS personId, coalesce(c.n, 0) AS created, coalesce(l.n, 0) AS liked
FROM Person p LEFT JOIN c ON c.id = p.id LEFT JOIN l ON l.id = p.id
ORDER BY created + liked DESC, personId
LIMIT 10;
