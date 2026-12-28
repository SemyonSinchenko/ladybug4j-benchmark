MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.ts - a.createdAt < INTERVAL('7 days')
RETURN count(*) AS transfers, count(DISTINCT a) AS accounts
