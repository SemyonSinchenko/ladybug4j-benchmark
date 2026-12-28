MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.ts >= timestamp('2024-10-01 00:00:00') AND t.ts < timestamp('2024-10-19 00:00:00')
RETURN count(DISTINCT a) AS accounts, count(*) AS transfers
