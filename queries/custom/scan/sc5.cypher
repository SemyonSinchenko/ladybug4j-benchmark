MATCH (a:Person)-[:KNOWS]-(b:Person)
RETURN count(*) AS pairs, min(a.gender) AS minGender, max(a.browserUsed) AS maxBrowser,
       min(b.browserUsed) AS minBrowser, max(b.locationIP) AS maxIp
