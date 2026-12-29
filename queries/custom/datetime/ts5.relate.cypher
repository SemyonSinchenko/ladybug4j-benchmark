MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WHERE c.creationDate - duration({hours: 12}) >= p.creationDate + duration({days: 90})
RETURN count(*) AS comments,
       count(CASE WHEN c.creationDate + duration({days: 7}) < p.creationDate + duration({days: 365}) THEN 1 END) AS firstYear,
       count(CASE WHEN c.creationDate - duration({days: 30, hours: 6}) > localdatetime('2012-06-30T00:00:00') THEN 1 END) AS lateDue
