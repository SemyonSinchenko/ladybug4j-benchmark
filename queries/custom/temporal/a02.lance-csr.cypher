MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.ts >= datetime('2024-10-01T00:00:00Z') AND t.ts < datetime('2024-10-19T00:00:00Z')
RETURN count(DISTINCT a.id) AS accounts, count(*) AS transfers
