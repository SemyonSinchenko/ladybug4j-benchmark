MATCH (person:Person {id: $id})-[:OWN]->(pAcc:Account)-[e2:TRANSFER]->(compAcc:Account)<-[:OWN]-(:Company)
WHERE $startTime < e2.createTime AND e2.createTime < $endTime
RETURN compAcc.id AS compAccountId, round((sum(e2.amount)) * 1000) / 1000 AS sumEdge2Amount
ORDER BY sumEdge2Amount DESC, compAccountId
