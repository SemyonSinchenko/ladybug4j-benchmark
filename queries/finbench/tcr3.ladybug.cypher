OPTIONAL MATCH p = (src:Account {id: $id1})-[:TRANSFER* SHORTEST 1..30 (r, _ | WHERE $startTime < r.createTime AND r.createTime < $endTime)]->(dst:Account {id: $id2})
RETURN CASE WHEN p IS NULL THEN -1 ELSE length(p) END AS shortestPathLength
