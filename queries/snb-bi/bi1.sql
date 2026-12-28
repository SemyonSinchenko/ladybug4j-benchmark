-- Q1. Posting summary
WITH message_count AS (
    SELECT count(*)::DOUBLE AS cnt FROM Message WHERE creationDate < $datetime
)
SELECT
    year(m.creationDate) AS "year",
    c.id IS NOT NULL AS isComment,
    CASE
        WHEN m.length <  40 THEN 0
        WHEN m.length <  80 THEN 1
        WHEN m.length < 160 THEN 2
        ELSE                     3
    END AS lengthCategory,
    count(*) AS messageCount,
    sum(m.length) / count(*)::DOUBLE AS averageMessageLength,
    sum(m.length) AS sumMessageLength,
    count(*) / mc.cnt AS percentageOfMessages
FROM Message m
LEFT JOIN Comment c ON c.id = m.id
CROSS JOIN message_count mc
WHERE m.creationDate < $datetime
  AND m.content IS NOT NULL
GROUP BY "year", isComment, lengthCategory, mc.cnt
ORDER BY "year" DESC, isComment ASC, lengthCategory ASC;
