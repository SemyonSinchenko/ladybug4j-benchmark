MATCH (person:Person {id: $id})-[:OWN]->(account:Account)
MATCH p = (other:Account)-[:TRANSFER*1..3]->(account)
WHERE all(e IN relationships(p) WHERE $startTime < e.createTime AND e.createTime < $endTime)
WITH p, other, [e IN relationships(p) | e.createTime] AS ts
WHERE all(i IN range(0, size(ts) - 2) WHERE ts[i] < ts[i + 1])
WITH DISTINCT other
MATCH (other)<-[d:DEPOSIT]-(loan:Loan)
WHERE $startTime < d.createTime AND d.createTime < $endTime
WITH DISTINCT other, loan
RETURN other.id AS otherId,
       round((sum(loan.loanAmount)) * 1000) / 1000 AS sumLoanAmount,
       round((sum(loan.balance)) * 1000) / 1000 AS sumLoanBalance
ORDER BY sumLoanAmount DESC, otherId
