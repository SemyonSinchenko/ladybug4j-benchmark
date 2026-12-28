// Ladybug's substring is 1-based (Neo4j: 0-based): start 7 here = start 6 in the reference.
MATCH (c:Comment)
WHERE c.content STARTS WITH 'About '
WITH substring(c.content, 7, 1) AS initial, size(c.content) AS len
RETURN initial, count(*) AS comments, sum(len) AS totalLength, max(len) AS maxLength
ORDER BY initial
LIMIT 100
