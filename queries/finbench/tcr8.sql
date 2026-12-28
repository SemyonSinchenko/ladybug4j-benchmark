-- Trails (no repeated edge) of 1..3 transfer/withdraw edges; edge identity = rowid (+ table tag).
WITH e AS (
    SELECT rowid * 2 AS eid, src, dst, amount FROM Account_TRANSFER_Account
    WHERE createTime > $startTime AND createTime < $endTime
    UNION ALL
    SELECT rowid * 2 + 1, src, dst, amount FROM Account_WITHDRAW_Account
    WHERE createTime > $startTime AND createTime < $endTime
), dep AS (
    SELECT dst AS acc, amount FROM Loan_DEPOSIT_Account
    WHERE src = $id AND createTime > $startTime AND createTime < $endTime
), h1 AS (
    SELECT e1.eid AS e1, e1.dst AS node, e1.amount AS amt
    FROM dep JOIN e e1 ON e1.src = dep.acc AND e1.amount > $threshold * dep.amount
), h2 AS (
    SELECT h1.e1, e2.eid AS e2, e2.dst AS node, e2.amount AS amt
    FROM h1 JOIN e e2 ON e2.src = h1.node AND e2.amount > $threshold * h1.amt AND e2.eid <> h1.e1
), h3 AS (
    SELECT e3.eid AS e3, e3.dst AS node, e3.amount AS amt
    FROM h2 JOIN e e3 ON e3.src = h2.node AND e3.amount > $threshold * h2.amt
                     AND e3.eid <> h2.e1 AND e3.eid <> h2.e2
), last_edges AS (
    SELECT node AS dst, e1 AS last, amt, 2 AS distance FROM h1
    UNION ALL SELECT node, e2, amt, 3 FROM h2
    UNION ALL SELECT node, e3, amt, 4 FROM h3
), per_edge AS (
    SELECT dst, last, any_value(amt) AS amt, min(distance) AS distance FROM last_edges GROUP BY dst, last
)
SELECT p.dst AS dstId, round(sum(p.amt) / any_value(l.loanAmount), 3) AS ratio, min(p.distance) AS minDistanceFromLoan
FROM per_edge p, Loan l
WHERE l.id = $id
GROUP BY p.dst
ORDER BY minDistanceFromLoan DESC, ratio DESC, dstId;
