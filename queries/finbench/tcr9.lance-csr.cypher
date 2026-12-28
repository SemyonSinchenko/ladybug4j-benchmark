MATCH (mid:Account {id: $id})
OPTIONAL MATCH (mid)<-[e1:DEPOSIT]-(:Loan)
WHERE $startTime < e1.createTime AND e1.createTime < $endTime AND e1.amount > $threshold
WITH mid, coalesce(sum(e1.amount), 0.0) AS sumEdge1
OPTIONAL MATCH (mid)-[e2:REPAY]->(:Loan)
WHERE $startTime < e2.createTime AND e2.createTime < $endTime AND e2.amount > $threshold
WITH mid, sumEdge1, count(e2) AS numEdge2, sum(e2.amount) AS sumEdge2
OPTIONAL MATCH (mid)<-[e3:TRANSFER]-(:Account)
WHERE $startTime < e3.createTime AND e3.createTime < $endTime AND e3.amount > $threshold
WITH mid, sumEdge1, numEdge2, sumEdge2, coalesce(sum(e3.amount), 0.0) AS sumEdge3
OPTIONAL MATCH (mid)-[e4:TRANSFER]->(:Account)
WHERE $startTime < e4.createTime AND e4.createTime < $endTime AND e4.amount > $threshold
WITH sumEdge1, numEdge2, sumEdge2, sumEdge3, count(e4) AS numEdge4, sum(e4.amount) AS sumEdge4
RETURN CASE WHEN numEdge2 = 0 THEN -1.0 ELSE round((sumEdge1 / sumEdge2) * 1000) / 1000 END AS ratioRepay,
       CASE WHEN numEdge4 = 0 THEN -1.0 ELSE round((sumEdge1 / sumEdge4) * 1000) / 1000 END AS ratioDeposit,
       CASE WHEN numEdge4 = 0 THEN -1.0 ELSE round((sumEdge3 / sumEdge4) * 1000) / 1000 END AS ratioTransfer
