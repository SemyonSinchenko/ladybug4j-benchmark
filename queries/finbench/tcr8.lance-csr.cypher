MATCH (loan:Loan {id: $id})-[d:DEPOSIT]->(src:Account)
WHERE $startTime < d.createTime AND d.createTime < $endTime
MATCH p = (src)-[:TRANSFER|WITHDRAW*1..3]->(dst:Account)
WHERE all(e IN relationships(p) WHERE $startTime < e.createTime AND e.createTime < $endTime)
WITH loan, d, p, dst, relationships(p) AS es
WHERE es[0].amount > $threshold * d.amount
  AND all(i IN range(1, size(es) - 1) WHERE es[i].amount > $threshold * es[i - 1].amount)
WITH loan, dst, es[size(es) - 1] AS last, length(p) + 1 AS distance
WITH loan, dst, last, min(distance) AS distance
WITH loan, dst, sum(last.amount) AS inflow, min(distance) AS minDistanceFromLoan
RETURN dst.id AS dstId, round((inflow / loan.loanAmount) * 1000) / 1000 AS ratio, minDistanceFromLoan
ORDER BY minDistanceFromLoan DESC, ratio DESC, dstId
