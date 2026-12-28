MATCH (acc:Account {id: $id})
OPTIONAL MATCH (acc)-[e1:TRANSFER]->(:Account)
WHERE $startTime < e1.createTime AND e1.createTime < $endTime
WITH acc, count(e1) AS numEdge1, sum(e1.amount) AS sumEdge1, max(e1.amount) AS maxEdge1
OPTIONAL MATCH (acc)<-[e2:TRANSFER]-(:Account)
WHERE $startTime < e2.createTime AND e2.createTime < $endTime
WITH numEdge1, sumEdge1, maxEdge1, count(e2) AS numEdge2, sum(e2.amount) AS sumEdge2, max(e2.amount) AS maxEdge2
RETURN CASE WHEN numEdge1 = 0 THEN 0.0 ELSE round((sumEdge1) * 1000) / 1000 END AS sumEdge1Amount,
       CASE WHEN numEdge1 = 0 THEN -1.0 ELSE round((maxEdge1) * 1000) / 1000 END AS maxEdge1Amount,
       numEdge1,
       CASE WHEN numEdge2 = 0 THEN 0.0 ELSE round((sumEdge2) * 1000) / 1000 END AS sumEdge2Amount,
       CASE WHEN numEdge2 = 0 THEN -1.0 ELSE round((maxEdge2) * 1000) / 1000 END AS maxEdge2Amount,
       numEdge2
