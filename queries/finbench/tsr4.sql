SELECT dst AS dstId, count(*) AS numEdges, round(sum(amount), 3) AS sumAmount
FROM Account_TRANSFER_Account
WHERE src = $id AND createTime > $startTime AND createTime < $endTime AND amount > $threshold
GROUP BY dst
ORDER BY sumAmount DESC, dstId;
