MATCH (person:Person {id: $id})-[:OWN]->(account:Account)
MATCH p = (other:Account)-[:TRANSFER* TRAIL 1..3 (r, _ | WHERE $startTime < r.createTime AND r.createTime < $endTime)]->(account)
WITH p, other, properties(rels(p), 'createTime') AS ts
WHERE all(i IN range(1, size(ts) - 1) WHERE ts[i] < ts[i + 1])
WITH DISTINCT other
MATCH (other)<-[d:DEPOSIT]-(loan:Loan)
WHERE $startTime < d.createTime AND d.createTime < $endTime
WITH DISTINCT other, loan
RETURN other.id AS otherId,
       round(sum(loan.loanAmount), 3) AS sumLoanAmount,
       round(sum(loan.balance), 3) AS sumLoanBalance
ORDER BY sumLoanAmount DESC, otherId
