MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WHERE c.creationDate - INTERVAL('12 hours') >= p.creationDate + INTERVAL('90 days')
RETURN count(*) AS comments,
       count(CASE WHEN c.creationDate + INTERVAL('7 days') < p.creationDate + INTERVAL('365 days') THEN 1 END) AS firstYear,
       count(CASE WHEN c.creationDate - INTERVAL('30 days 6 hours') > timestamp('2012-06-30 00:00:00') THEN 1 END) AS lateDue
