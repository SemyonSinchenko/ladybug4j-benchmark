MATCH (:Account)-[t:Transfer]->(:Account)
WITH t.amount * 100 + 1250 - 99 AS grossCents
WHERE grossCents > 999999
RETURN count(*) AS transfers, sum(toInteger(grossCents)) AS cents
