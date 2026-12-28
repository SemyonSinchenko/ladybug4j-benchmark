MATCH p = (p1:Person {id: $id})-[:GUARANTEE*1..]->(other:Person)
WHERE all(e IN relationships(p) WHERE $startTime < e.createTime AND e.createTime < $endTime)
WITH DISTINCT other
MATCH (other)-[:APPLY]->(loan:Loan)
WITH DISTINCT loan
RETURN coalesce(round((sum(loan.loanAmount)) * 1000) / 1000, 0.0) AS sumLoanAmount, count(loan) AS numLoans
