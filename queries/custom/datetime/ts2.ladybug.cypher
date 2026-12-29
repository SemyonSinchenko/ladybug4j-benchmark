MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WITH c.creationDate AS ts, p.birthday AS b
WITH date_part('dayofweek', ts) AS dow, date_part('week', ts) AS week, date_part('dayofweek', b) AS bdow
RETURN CASE WHEN dow = 0 THEN 7 ELSE dow END AS dayOfWeek, count(*) AS comments,
       sum(week) AS sumWeek, sum(CASE WHEN bdow = 0 THEN 7 ELSE bdow END) AS sumBirthDayOfWeek
ORDER BY dayOfWeek
