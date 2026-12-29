MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WHERE to_epoch_ms(c.creationDate) - 43200000 >= to_epoch_ms(p.creationDate) + 7776000000
RETURN count(*) AS comments,
       count(CASE WHEN to_epoch_ms(c.creationDate) + 604800000 < to_epoch_ms(p.creationDate) + 31536000000 THEN 1 END) AS firstYear,
       count(CASE WHEN to_epoch_ms(c.creationDate) - 2613600000 > to_epoch_ms(datetime('2012-06-30T00:00:00Z')) THEN 1 END) AS lateDue
