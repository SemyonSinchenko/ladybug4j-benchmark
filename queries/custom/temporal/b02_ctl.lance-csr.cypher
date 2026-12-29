MATCH (s:Account)-[t1:Transfer]->(m:Account)<-[t2:Transfer]-(o:Account)
WHERE o.id <> s.id
WITH m.id AS account, t1.ts AS opened, count(DISTINCT o.id) AS followers
WHERE followers >= 19
RETURN count(DISTINCT account) AS accounts
