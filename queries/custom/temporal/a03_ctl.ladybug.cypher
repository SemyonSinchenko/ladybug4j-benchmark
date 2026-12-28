MATCH (a:Account)-[t:Transfer]->(:Account)
RETURN t.currency AS currency, count(*) AS transfers, sum(CAST(t.amount * 100 AS INT64)) AS cents
ORDER BY currency, transfers, cents
