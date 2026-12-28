MATCH p = (p1:Person {id: $id})-[:GUARANTEE* TRAIL 1..30 (r, _ | WHERE $startTime < r.createTime AND r.createTime < $endTime)]->(other:Person)
WITH DISTINCT other
MATCH (other)-[:APPLY]->(loan:Loan)
WITH DISTINCT loan
RETURN coalesce(round(sum(loan.loanAmount), 3), 0.0) AS sumLoanAmount, count(loan) AS numLoans
