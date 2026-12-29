MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WITH date_trunc('month', c.creationDate) AS month,
     date_trunc('week', c.creationDate) AS week,
     date_trunc('month', p.birthday) AS birthMonth
RETURN month, count(*) AS comments, count(DISTINCT week) AS weeks, count(DISTINCT birthMonth) AS birthMonths
ORDER BY month
