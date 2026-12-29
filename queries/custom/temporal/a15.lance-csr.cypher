MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.ts >= datetime('2024-10-01T00:00:00Z') AND t.ts < datetime('2024-10-08T00:00:00Z')
  AND t.amount * 1080 + t.amount * 15
      + 25000 > 20000000
RETURN count(*) AS flagged, count(DISTINCT a.id) AS accounts, sum(toInteger(t.amount * 100)) AS cents
