MATCH (a:Account)-[t:Transfer]->(:Account)
RETURN count(*) AS transfers, count(DISTINCT a) AS accounts
