MATCH (p:Person)-[:LIKES]->(m:Post:Comment)-[:HAS_CREATOR]->(c:Person)
WHERE (p.gender = c.gender) XOR (p.browserUsed = m.browserUsed) XOR (m.length > 100)
RETURN CASE
         WHEN p.gender = c.gender AND p.browserUsed = c.browserUsed THEN 'twin'
         WHEN p.gender = c.gender THEN 'gender'
         WHEN p.browserUsed = m.browserUsed OR c.browserUsed = m.browserUsed THEN 'browser'
         ELSE 'other'
       END AS kind,
       count(*) AS likes
ORDER BY kind
