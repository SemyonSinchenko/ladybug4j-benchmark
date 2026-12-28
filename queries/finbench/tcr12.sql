SELECT compAccountId, round(sum(amount), 3) AS sumEdge2Amount
FROM GRAPH_TABLE (g
    MATCH (person:Person WHERE person.id = $id)-[o1:Person_OWN_Account]->(pAcc:Account)
          -[e2:Account_TRANSFER_Account]->(compAcc:Account)<-[o2:Company_OWN_Account]-(company:Company)
    WHERE e2.createTime > $startTime AND e2.createTime < $endTime
    COLUMNS (compAcc.id AS compAccountId, e2.amount AS amount)
)
GROUP BY compAccountId
ORDER BY sumEdge2Amount DESC, compAccountId;
