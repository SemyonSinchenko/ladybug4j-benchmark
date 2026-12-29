MATCH (:Account)-[t:Transfer]->(:Account)
WITH (t.amount * 1080 - t.amount * 15 + 25000) * 97 AS net100k
WHERE net100k > 900000000
RETURN count(*) AS transfers, sum(toInteger(net100k * 100)) AS units
