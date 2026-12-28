SELECT substring(content, 7, 1) AS initial, count(*) AS comments,
       sum(length(content)) AS totalLength, max(length(content)) AS maxLength
FROM Comment
WHERE starts_with(content, 'About ')
GROUP BY initial
ORDER BY initial
LIMIT 100;
