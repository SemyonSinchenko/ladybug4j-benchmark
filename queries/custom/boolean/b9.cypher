MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
RETURN count(*) AS comments,
       count(CASE WHEN (c.length > 10 AND c.id % 2 = 0) OR (p.gender = 'female' AND NOT (c.browserUsed = p.browserUsed)) THEN 1 END) AS k1,
       count(CASE WHEN NOT (c.id % 3 = 0 OR (c.length % 4 = 1 AND p.id % 5 < 2)) AND c.creationDate > p.creationDate THEN 1 END) AS k2,
       count(CASE WHEN (c.browserUsed = 'Chrome' OR c.browserUsed = 'Firefox') AND NOT (p.browserUsed = c.browserUsed AND c.length < 50) THEN 1 END) AS k3,
       count(CASE WHEN NOT ((c.id % 7 < 3 AND p.id % 7 > 3) OR (c.length % 6 = 0 AND p.gender = 'male')) OR c.length > 150 THEN 1 END) AS k4,
       count(CASE WHEN ((c.id % 11 > 4 AND p.id % 11 > 4) OR (c.id % 11 <= 4 AND p.id % 11 <= 4)) AND (c.length > 5 OR NOT (c.creationDate > p.creationDate)) THEN 1 END) AS k5,
       count(CASE WHEN NOT (NOT (c.id % 13 < 6) OR NOT (p.browserUsed <> 'Opera' AND c.length % 3 <> 2)) THEN 1 END) AS k6
