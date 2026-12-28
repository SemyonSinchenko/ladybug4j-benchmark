WITH e1 AS (
    SELECT coalesce(sum(amount), 0.0) AS s FROM Loan_DEPOSIT_Account
    WHERE dst = $id AND createTime > $startTime AND createTime < $endTime AND amount > $threshold
), e2 AS (
    SELECT count(*) AS n, sum(amount) AS s FROM Account_REPAY_Loan
    WHERE src = $id AND createTime > $startTime AND createTime < $endTime AND amount > $threshold
), e3 AS (
    SELECT coalesce(sum(amount), 0.0) AS s FROM Account_TRANSFER_Account
    WHERE dst = $id AND createTime > $startTime AND createTime < $endTime AND amount > $threshold
), e4 AS (
    SELECT count(*) AS n, sum(amount) AS s FROM Account_TRANSFER_Account
    WHERE src = $id AND createTime > $startTime AND createTime < $endTime AND amount > $threshold
)
SELECT CASE WHEN e2.n = 0 THEN -1.0 ELSE round(e1.s / e2.s, 3) END AS ratioRepay,
       CASE WHEN e4.n = 0 THEN -1.0 ELSE round(e1.s / e4.s, 3) END AS ratioDeposit,
       CASE WHEN e4.n = 0 THEN -1.0 ELSE round(e3.s / e4.s, 3) END AS ratioTransfer
FROM Account a, e1, e2, e3, e4
WHERE a.id = $id;
