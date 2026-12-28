SELECT DISTINCT dstId
FROM GRAPH_TABLE (g
    MATCH (src:Account WHERE src.id = $id)<-[e1:Account_TRANSFER_Account]-(mid:Account)
          -[e2:Account_TRANSFER_Account]->(dst:Account)
    WHERE dst.isBlocked AND dst.id <> src.id
      AND e1.createTime > $startTime AND e1.createTime < $endTime
      AND e2.createTime > $startTime AND e2.createTime < $endTime
    COLUMNS (dst.id AS dstId)
)
ORDER BY dstId;
