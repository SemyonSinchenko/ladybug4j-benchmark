MATCH (person:Person {id: $id})-[:OWN]->(src:Account)
MATCH p = (src)-[:TRANSFER* TRAIL 1..3 (r, _ | WHERE $startTime < r.createTime AND r.createTime < $endTime)]->(dst:Account)
WITH p, properties(rels(p), 'createTime') AS ts, properties(nodes(p), 'id') AS ids
WHERE all(i IN range(1, size(ts) - 1) WHERE ts[i] < ts[i + 1])
  AND all(i IN range(1, size(ids) - 1) WHERE all(j IN range(i + 1, size(ids)) WHERE ids[i] <> ids[j]))
RETURN DISTINCT ids AS path, length(p) AS pathLength
ORDER BY pathLength DESC
