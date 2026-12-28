MATCH (dst:Account {id: $id})<-[e:TRANSFER]-(src:Account)
WHERE $startTime < e.createTime AND e.createTime < $endTime AND e.amount > $threshold
RETURN src.id AS srcId, count(e) AS numEdges, round((sum(e.amount)) * 1000) / 1000 AS sumAmount
ORDER BY sumAmount DESC, srcId
