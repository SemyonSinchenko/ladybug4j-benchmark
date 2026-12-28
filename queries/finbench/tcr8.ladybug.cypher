MATCH (loan:Loan {id: $id})-[d:DEPOSIT]->(src:Account)
WHERE $startTime < d.createTime AND d.createTime < $endTime
MATCH p = (src)-[:TRANSFER|WITHDRAW* TRAIL 1..3 (r, _ | WHERE $startTime < r.createTime AND r.createTime < $endTime)]->(dst:Account)
WITH loan, d, p, dst, properties(rels(p), 'amount') AS amts, $threshold AS threshold
WHERE amts[1] > threshold * d.amount
  AND all(i IN range(2, size(amts)) WHERE amts[i] > threshold * amts[i - 1])
WITH loan, dst, id(list_extract(rels(p), size(amts))) AS lastId, amts[size(amts)] AS lastAmount, length(p) + 1 AS distance
WITH loan, dst, lastId, lastAmount, min(distance) AS distance
WITH loan, dst, sum(lastAmount) AS inflow, min(distance) AS minDistanceFromLoan
RETURN dst.id AS dstId, round(inflow / loan.loanAmount, 3) AS ratio, minDistanceFromLoan
ORDER BY minDistanceFromLoan DESC, ratio DESC, dstId
