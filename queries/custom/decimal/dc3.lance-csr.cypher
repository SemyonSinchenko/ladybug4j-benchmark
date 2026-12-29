MATCH (:Account)-[t:Transfer]->(:Account)
RETURN t.currency AS currency, count(*) AS transfers,
       sum(toInteger(t.amount * 1082500)) AS micros
ORDER BY currency
