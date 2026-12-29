MATCH (c:Comment)
RETURN count(*) AS comments, sum(c.length) AS sumLength
