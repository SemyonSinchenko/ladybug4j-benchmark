-- Q7. Related topics
SELECT rt.name AS "relatedTag.name", count(DISTINCT r.src) AS "count"
FROM Tag t
JOIN Message_HAS_TAG_Tag mt ON mt.dst = t.id
JOIN Comment_REPLY_OF_Message r ON r.dst = mt.src
JOIN Comment_HAS_TAG_Tag ct ON ct.src = r.src
JOIN Tag rt ON rt.id = ct.dst
WHERE t.name = $tag
  AND NOT EXISTS (SELECT 1 FROM Comment_HAS_TAG_Tag x WHERE x.src = r.src AND x.dst = t.id)
GROUP BY rt.name
ORDER BY "count" DESC, rt.name ASC
LIMIT 100;
