MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE date_part('epoch', t.ts) - date_part('epoch', a.createdAt) < 604800
RETURN count(*) AS transfers, count(DISTINCT a.id) AS accounts
