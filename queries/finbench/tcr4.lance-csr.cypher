MATCH (src:Account {id: $id1})-[e1:TRANSFER]->(dst:Account {id: $id2})
WHERE $startTime < e1.createTime AND e1.createTime < $endTime
WITH DISTINCT src, dst
MATCH (dst)-[e3:TRANSFER]->(other:Account)
WHERE $startTime < e3.createTime AND e3.createTime < $endTime
WITH src, other, count(e3) AS numEdge3, sum(e3.amount) AS sumEdge3, max(e3.amount) AS maxEdge3
MATCH (other)-[e2:TRANSFER]->(src)
WHERE $startTime < e2.createTime AND e2.createTime < $endTime
WITH other, numEdge3, sumEdge3, maxEdge3,
     count(e2) AS numEdge2, sum(e2.amount) AS sumEdge2, max(e2.amount) AS maxEdge2
RETURN other.id AS otherId,
       numEdge2, round((sumEdge2) * 1000) / 1000 AS sumEdge2Amount, round((maxEdge2) * 1000) / 1000 AS maxEdge2Amount,
       numEdge3, round((sumEdge3) * 1000) / 1000 AS sumEdge3Amount, round((maxEdge3) * 1000) / 1000 AS maxEdge3Amount
ORDER BY sumEdge2Amount DESC, sumEdge3Amount DESC, otherId
