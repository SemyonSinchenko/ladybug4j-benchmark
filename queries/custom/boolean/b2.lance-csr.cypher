MATCH (p:Person)-[:LIKES]->(m:Post:Comment)-[:HAS_CREATOR]->(c:Person)
WHERE ((CASE WHEN p.gender = c.gender THEN 1 ELSE 0 END)
     + (CASE WHEN p.browserUsed = m.browserUsed THEN 1 ELSE 0 END)
     + (CASE WHEN m.length > 100 THEN 1 ELSE 0 END)) % 2 = 1
RETURN CASE
         WHEN p.gender = c.gender AND p.browserUsed = c.browserUsed THEN 'twin'
         WHEN p.gender = c.gender THEN 'gender'
         WHEN p.browserUsed = m.browserUsed OR c.browserUsed = m.browserUsed THEN 'browser'
         ELSE 'other'
       END AS kind,
       count(*) AS likes
ORDER BY kind
