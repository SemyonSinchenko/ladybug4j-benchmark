MATCH (a:Account)-[t:Transfer]->(:Account)
WHERE t.amount * 1080 - t.amount * 15
      + 25000 > 9500000
RETURN a.id AS account, count(*) AS flagged
ORDER BY account, flagged
