MATCH p = (a:Account)-[:Transfer*2..4 (r, _ | WHERE r.amount >= 15000.00)]->(b:Account)
WHERE all(i IN range(1, length(p) - 1) WHERE properties(rels(p), 'ts')[i + 1] > properties(rels(p), 'ts')[i])
  AND properties(rels(p), 'ts')[length(p)] - properties(rels(p), 'ts')[1] < INTERVAL('24 hours')
RETURN count(DISTINCT a) AS accounts
