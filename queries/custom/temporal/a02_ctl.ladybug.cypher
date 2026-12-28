MATCH (a:Account)-[t:Transfer]->(:Account)
RETURN count(DISTINCT a) AS accounts, count(*) AS transfers
