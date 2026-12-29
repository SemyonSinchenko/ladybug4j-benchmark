MATCH (a:Account)-[r1:Transfer]->(x1:Account)
MATCH (x1)-[r2:Transfer]->(b:Account)
WHERE r1.amount >= 15000 AND r2.amount >= 15000
WITH count(*) AS c2
MATCH (a:Account)-[r1:Transfer]->(x1:Account)
MATCH (x1)-[r2:Transfer]->(x2:Account)
MATCH (x2)-[r3:Transfer]->(b:Account)
WHERE r1.amount >= 15000 AND r2.amount >= 15000 AND r3.amount >= 15000
WITH c2, count(*) AS c3
RETURN c2 + c3 AS paths
