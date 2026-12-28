MATCH p = (a:Account)-[:Transfer*2..2 (r, _ | WHERE r.amount >= 15000.00)]->(b:Account)
RETURN count(DISTINCT a) AS accounts
