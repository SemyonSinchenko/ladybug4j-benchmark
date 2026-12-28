MATCH (src:Account {id: $id})<-[e1:TRANSFER]-(mid:Account)-[e2:TRANSFER]->(dst:Account)
WHERE dst.isBlocked = true AND dst <> src
  AND $startTime < e1.createTime AND e1.createTime < $endTime
  AND $startTime < e2.createTime AND e2.createTime < $endTime
RETURN DISTINCT dst.id AS dstId
ORDER BY dstId
