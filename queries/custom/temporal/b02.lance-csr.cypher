MATCH (s:Account)-[t1:Transfer]->(m:Account)<-[t2:Transfer]-(o:Account)
WHERE o.id <> s.id AND t2.ts >= t1.ts AND date_part('epoch', t2.ts) - date_part('epoch', t1.ts) < 3600
WITH m.id AS account, t1.ts AS opened, count(DISTINCT o.id) AS followers
WHERE followers >= 19
RETURN count(DISTINCT account) AS accounts
