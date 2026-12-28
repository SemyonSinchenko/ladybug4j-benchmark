OPTIONAL MATCH p = shortestPath((src:Account {id: $id1})-[:TRANSFER*]->(dst:Account {id: $id2}))
WHERE all(e IN relationships(p) WHERE $startTime < e.createTime AND e.createTime < $endTime)
RETURN CASE WHEN p IS NULL THEN -1 ELSE length(p) END AS shortestPathLength
