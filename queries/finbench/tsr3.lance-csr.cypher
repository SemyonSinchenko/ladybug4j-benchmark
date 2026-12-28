MATCH (dst:Account {id: $id})
OPTIONAL MATCH (dst)<-[e2:TRANSFER]-(:Account)
WHERE $startTime < e2.createTime AND e2.createTime < $endTime
WITH dst, count(e2) AS numEdge2
OPTIONAL MATCH (dst)<-[e1:TRANSFER]-(src:Account)
WHERE src.isBlocked = true AND $startTime < e1.createTime AND e1.createTime < $endTime AND e1.amount > $threshold
WITH numEdge2, count(e1) AS numEdge1
RETURN CASE WHEN numEdge2 = 0 THEN -1.0 ELSE round((1.0 * numEdge1 / numEdge2) * 1000) / 1000 END AS blockRatio
