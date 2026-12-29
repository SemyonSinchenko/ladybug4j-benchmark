MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WITH c.creationDate AS ts
RETURN ts.year AS year, ts.month AS month, count(*) AS comments,
       sum(ts.day) AS sumDay, sum(ts.hour) AS sumHour, sum(ts.minute) AS sumMinute
ORDER BY year, month
