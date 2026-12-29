MATCH (a:Account)-[t:Transfer]->(:Account)
RETURN count(DISTINCT a.id) AS accounts, count(*) AS transfers
