WITH t AS (
    SELECT src, dst, createTime AS ts FROM Account_TRANSFER_Account
    WHERE createTime > $startTime AND createTime < $endTime
), acc AS (
    SELECT dst AS id FROM Person_OWN_Account WHERE src = $id
), others AS (
    SELECT t1.src AS other FROM t t1 JOIN acc ON t1.dst = acc.id
    UNION
    SELECT t1.src FROM t t1 JOIN t t2 ON t2.src = t1.dst AND t2.ts > t1.ts JOIN acc ON t2.dst = acc.id
    UNION
    SELECT t1.src FROM t t1 JOIN t t2 ON t2.src = t1.dst AND t2.ts > t1.ts
                     JOIN t t3 ON t3.src = t2.dst AND t3.ts > t2.ts JOIN acc ON t3.dst = acc.id
), other_loan AS (
    SELECT DISTINCT o.other, l.id, l.loanAmount, l.balance
    FROM others o
    JOIN Loan_DEPOSIT_Account d ON d.dst = o.other
    JOIN Loan l ON l.id = d.src
    WHERE d.createTime > $startTime AND d.createTime < $endTime
)
SELECT other AS otherId, round(sum(loanAmount), 3) AS sumLoanAmount, round(sum(balance), 3) AS sumLoanBalance
FROM other_loan
GROUP BY other
ORDER BY sumLoanAmount DESC, otherId;
