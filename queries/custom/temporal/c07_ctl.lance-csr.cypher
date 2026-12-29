MATCH p = (a:Account)-[:Transfer*2..4]->(b:Account)
WHERE all(r IN relationships(p) WHERE r.amount >= 15000)
RETURN count(DISTINCT a.id) AS accounts
