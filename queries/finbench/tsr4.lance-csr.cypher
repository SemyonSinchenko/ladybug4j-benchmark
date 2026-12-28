MATCH (src:Account {id: $id})-[e:TRANSFER]->(dst:Account)
WHERE $startTime < e.createTime AND e.createTime < $endTime AND e.amount > $threshold
RETURN dst.id AS dstId, count(e) AS numEdges, round((sum(e.amount)) * 1000) / 1000 AS sumAmount
ORDER BY sumAmount DESC, dstId
