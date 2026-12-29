MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WITH c.creationDate AS ts, p.birthday AS b
RETURN ts.dayOfWeek AS dayOfWeek, count(*) AS comments,
       sum(ts.week) AS sumWeek, sum(b.dayOfWeek) AS sumBirthDayOfWeek
ORDER BY dayOfWeek
