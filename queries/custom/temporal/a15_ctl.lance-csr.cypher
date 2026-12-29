MATCH (a:Account)-[t:Transfer]->(:Account)
RETURN count(*) AS flagged, count(DISTINCT a.id) AS accounts, sum(toInteger(t.amount * 100)) AS cents
