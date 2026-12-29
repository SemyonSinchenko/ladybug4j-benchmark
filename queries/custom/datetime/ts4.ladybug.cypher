MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WITH CAST(c.creationDate AS DATE) AS d, p.birthday AS b
RETURN count(*) AS comments,
       sum(d - b) AS sumAgeDays,
       count(CASE WHEN date_part('month', d) = date_part('month', b) AND date_part('day', d) = date_part('day', b) THEN 1 END) AS onBirthday,
       min(d) AS firstDay, max(d) AS lastDay
