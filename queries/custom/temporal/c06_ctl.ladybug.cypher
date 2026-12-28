MATCH p = (a:Account)-[:Transfer*2..3 (r, _ | WHERE r.amount >= 15000.00)]->(b:Account)
WHERE a.id < 1000
RETURN DISTINCT a.id AS source, b.id AS target
ORDER BY source, target
