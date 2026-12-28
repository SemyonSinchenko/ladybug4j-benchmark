MATCH (c:Comment)
WHERE c.content STARTS WITH 'About '
WITH substring(c.content, 6, 1) AS initial, size(c.content) AS len
RETURN initial, count(*) AS comments, sum(len) AS totalLength, max(len) AS maxLength
ORDER BY initial
LIMIT 100
