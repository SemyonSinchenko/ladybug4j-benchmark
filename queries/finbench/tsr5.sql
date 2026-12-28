SELECT src AS srcId, count(*) AS numEdges, round(sum(amount), 3) AS sumAmount
FROM Account_TRANSFER_Account
WHERE dst = $id AND createTime > $startTime AND createTime < $endTime AND amount > $threshold
GROUP BY src
ORDER BY sumAmount DESC, srcId;
