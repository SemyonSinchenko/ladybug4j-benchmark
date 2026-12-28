-- Q2. Tag evolution
WITH tags AS (
    SELECT t.id, t.name
    FROM TagClass tc
    JOIN Tag_HAS_TYPE_TagClass ht ON ht.dst = tc.id
    JOIN Tag t ON t.id = ht.src
    WHERE tc.name = $tagClass
), counts AS (
    SELECT
        t.id,
        count(*) FILTER (WHERE m.creationDate < $date + INTERVAL 100 DAY) AS c1,
        count(*) FILTER (WHERE m.creationDate >= $date + INTERVAL 100 DAY) AS c2
    FROM tags t
    JOIN Message_HAS_TAG_Tag mt ON mt.dst = t.id
    JOIN Message m ON m.id = mt.src
    WHERE $date <= m.creationDate AND m.creationDate < $date + INTERVAL 200 DAY
    GROUP BY t.id
)
SELECT
    t.name AS "tag.name",
    coalesce(c.c1, 0) AS countWindow1,
    coalesce(c.c2, 0) AS countWindow2,
    abs(coalesce(c.c1, 0) - coalesce(c.c2, 0)) AS diff
FROM tags t
LEFT JOIN counts c ON c.id = t.id
ORDER BY diff DESC, t.name ASC
LIMIT 100;
