MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WITH datetime.truncate('month', c.creationDate) AS month,
     datetime.truncate('week', c.creationDate) AS week,
     date.truncate('month', p.birthday) AS birthMonth
RETURN month, count(*) AS comments, count(DISTINCT week) AS weeks, count(DISTINCT birthMonth) AS birthMonths
ORDER BY month
