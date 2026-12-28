MATCH (person:Person {id: $id})-[:OWN]->(src:Account)
MATCH p = (src)-[:TRANSFER*1..3]->(dst:Account)
WHERE all(e IN relationships(p) WHERE $startTime < e.createTime AND e.createTime < $endTime)
WITH p, [e IN relationships(p) | e.createTime] AS ts, [n IN nodes(p) | n.id] AS ids
WHERE all(i IN range(0, size(ts) - 2) WHERE ts[i] < ts[i + 1])
  AND all(i IN range(0, size(ids) - 2) WHERE all(j IN range(i + 1, size(ids) - 1) WHERE ids[i] <> ids[j]))
RETURN DISTINCT ids AS path, length(p) AS pathLength
ORDER BY pathLength DESC
