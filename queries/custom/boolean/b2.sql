SELECT kind, count(*) AS likes
FROM GRAPH_TABLE (g
    MATCH (p:Person)-[l:Person_LIKES_Message]->(m:Message)-[hc:Message_HAS_CREATOR_Person]->(c:Person)
    WHERE ((p.gender = c.gender) <> (p.browserUsed = m.browserUsed)) <> (m.length > 100)
    COLUMNS (CASE
               WHEN p.gender = c.gender AND p.browserUsed = c.browserUsed THEN 'twin'
               WHEN p.gender = c.gender THEN 'gender'
               WHEN p.browserUsed = m.browserUsed OR c.browserUsed = m.browserUsed THEN 'browser'
               ELSE 'other'
             END AS kind)
)
GROUP BY kind
ORDER BY kind;
