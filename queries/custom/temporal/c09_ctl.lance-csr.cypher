MATCH (a:Account)-[r1:Transfer]->(x1:Account)
MATCH (x1)-[r2:Transfer]->(b:Account)
WHERE a.id < 1000 AND r1.amount >= 15000 AND r2.amount >= 15000
RETURN DISTINCT a.id AS source, b.id AS target
UNION
MATCH (a:Account)-[r1:Transfer]->(x1:Account)
MATCH (x1)-[r2:Transfer]->(x2:Account)
MATCH (x2)-[r3:Transfer]->(b:Account)
WHERE a.id < 1000 AND r1.amount >= 15000 AND r2.amount >= 15000 AND r3.amount >= 15000
RETURN DISTINCT a.id AS source, b.id AS target
UNION
MATCH (a:Account)-[r1:Transfer]->(x1:Account)
MATCH (x1)-[r2:Transfer]->(x2:Account)
MATCH (x2)-[r3:Transfer]->(x3:Account)
MATCH (x3)-[r4:Transfer]->(b:Account)
WHERE a.id < 1000 AND r1.amount >= 15000 AND r2.amount >= 15000 AND r3.amount >= 15000 AND r4.amount >= 15000
RETURN DISTINCT a.id AS source, b.id AS target
