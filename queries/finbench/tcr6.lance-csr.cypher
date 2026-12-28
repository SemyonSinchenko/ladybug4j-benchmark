MATCH (dstCard:Account {id: $id})<-[e2:WITHDRAW]-(mid:Account)
WHERE $startTime < e2.createTime AND e2.createTime < $endTime AND e2.amount > $threshold2
WITH mid, sum(e2.amount) AS sumEdge2
MATCH (mid)<-[e1:TRANSFER]-(src:Account)
WHERE $startTime < e1.createTime AND e1.createTime < $endTime AND e1.amount > $threshold1
WITH mid, sumEdge2, count(e1) AS numEdge1, sum(e1.amount) AS sumEdge1
WHERE numEdge1 > 3
RETURN mid.id AS midId, round((sumEdge1) * 1000) / 1000 AS sumEdge1Amount, round((sumEdge2) * 1000) / 1000 AS sumEdge2Amount
ORDER BY sumEdge2Amount DESC, midId
