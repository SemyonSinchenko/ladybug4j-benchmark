-- Persons reachable over >= 1 guarantee edges inside the window (set semantics, any depth).
WITH RECURSIVE g AS (
    SELECT src, dst FROM Person_GUARANTEE_Person
    WHERE createTime > $startTime AND createTime < $endTime
), reach(node) AS (
    SELECT dst FROM g WHERE src = $id
    UNION
    SELECT g.dst FROM reach r JOIN g ON g.src = r.node
), loans AS (
    SELECT DISTINCT l.id, l.loanAmount
    FROM reach r JOIN Person_APPLY_Loan a ON a.src = r.node JOIN Loan l ON l.id = a.dst
)
SELECT coalesce(round(sum(loanAmount), 3), 0.0) AS sumLoanAmount, count(*) AS numLoans FROM loans;
