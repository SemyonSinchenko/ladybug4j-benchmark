MATCH (mid:Account {id: $id})
OPTIONAL MATCH (src:Account)-[e1:TRANSFER]->(mid)
WHERE $startTime < e1.createTime AND e1.createTime < $endTime AND e1.amount > $threshold
WITH mid, count(DISTINCT src) AS numSrc, coalesce(sum(e1.amount), 0.0) AS sumIn
OPTIONAL MATCH (mid)-[e2:TRANSFER]->(dst:Account)
WHERE $startTime < e2.createTime AND e2.createTime < $endTime AND e2.amount > $threshold
WITH numSrc, sumIn, count(DISTINCT dst) AS numDst, count(e2) AS numEdge2, sum(e2.amount) AS sumOut
RETURN numSrc, numDst,
       CASE WHEN numEdge2 = 0 THEN -1.0 ELSE round((sumIn / sumOut) * 1000) / 1000 END AS inOutRatio
