MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.amount * CAST(1.08 AS DECIMAL(3, 2)) - t.amount * CAST(0.015 AS DECIMAL(4, 3))
      + CAST(25 AS DECIMAL(18, 2)) > CAST(9500 AS DECIMAL(18, 2))
RETURN a.id AS account, count(*) AS flagged
ORDER BY account, flagged
