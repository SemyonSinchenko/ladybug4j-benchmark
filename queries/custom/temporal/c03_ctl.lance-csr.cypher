MATCH p = (a:Account)-[:Transfer*2..2]->(b:Account)
WHERE all(r IN relationships(p) WHERE r.amount >= 15000)
  AND a.id < 1000
RETURN DISTINCT a.id AS source, b.id AS target
ORDER BY source, target
