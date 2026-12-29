MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WITH c.creationDate AS ts
RETURN date_part('year', ts) AS year, date_part('month', ts) AS month, count(*) AS comments,
       sum(date_part('day', ts)) AS sumDay, sum(date_part('hour', ts)) AS sumHour, sum(date_part('minute', ts)) AS sumMinute
ORDER BY year, month
