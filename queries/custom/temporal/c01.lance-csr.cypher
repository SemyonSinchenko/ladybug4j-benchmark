MATCH p = (a:Account)-[:Transfer*2..2]->(b:Account)
WHERE all(r IN relationships(p) WHERE r.amount >= 15000)
  AND all(i IN range(0, length(p) - 2) WHERE relationships(p)[i + 1].ts > relationships(p)[i].ts)
  AND date_part('epoch', last(relationships(p)).ts) - date_part('epoch', head(relationships(p)).ts) < 86400
RETURN count(DISTINCT a.id) AS accounts
