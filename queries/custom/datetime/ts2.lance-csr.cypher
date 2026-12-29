MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WITH c.creationDate AS ts, p.birthday AS b
RETURN date_part('isodow', ts) AS dayOfWeek, count(*) AS comments,
       sum(date_part('week', ts)) AS sumWeek, sum(date_part('isodow', b)) AS sumBirthDayOfWeek
ORDER BY dayOfWeek
