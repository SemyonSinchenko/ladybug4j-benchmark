MATCH (p1:Person {id: $pid1}), (p2:Person {id: $pid2})
OPTIONAL MATCH (p1)-[e1:INVEST]->(c1:Company)
WHERE $startTime < e1.createTime AND e1.createTime < $endTime
WITH p1, p2, count(DISTINCT c1) AS n1
OPTIONAL MATCH (p2)-[e2:INVEST]->(c2:Company)
WHERE $startTime < e2.createTime AND e2.createTime < $endTime
WITH p1, p2, n1, count(DISTINCT c2) AS n2
OPTIONAL MATCH (p1)-[e3:INVEST]->(c:Company)<-[e4:INVEST]-(p2)
WHERE $startTime < e3.createTime AND e3.createTime < $endTime
  AND $startTime < e4.createTime AND e4.createTime < $endTime
WITH n1, n2, count(DISTINCT c) AS inter
RETURN CASE WHEN n1 + n2 - inter = 0 THEN 0.0
            ELSE round((1.0 * inter / (n1 + n2 - inter)) * 1000) / 1000 END AS jaccardSimilarity
