MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
RETURN count(*) AS comments, min(c.creationDate) AS minCts, max(c.creationDate) AS maxCts,
       min(p.creationDate) AS minPts, max(p.creationDate) AS maxPts,
       min(p.birthday) AS minBirthday, max(p.birthday) AS maxBirthday
