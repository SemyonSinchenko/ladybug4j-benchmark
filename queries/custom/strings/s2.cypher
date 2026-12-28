MATCH (a:Person)-[:KNOWS]-(b:Person)<-[:HAS_CREATOR]-(c:Comment)
WHERE c.content =~ '(?i).*(war|battle|army|empire).*'
RETURN a.browserUsed AS browser, count(*) AS paths
ORDER BY browser
