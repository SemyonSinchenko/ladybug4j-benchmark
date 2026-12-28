MATCH (a:Account)-[t:Transfer]->(:Account)
RETURN count(*) AS flagged, count(DISTINCT a) AS accounts, sum(CAST(t.amount * 100 AS INT64)) AS cents
