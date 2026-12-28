MATCH p = (account:Account {id: $id})-[:TRANSFER*1..3]->(other:Account)
WHERE all(e IN relationships(p) WHERE $startTime < e.createTime AND e.createTime < $endTime)
WITH p, other, [e IN relationships(p) | e.createTime] AS ts
WHERE all(i IN range(0, size(ts) - 2) WHERE ts[i] < ts[i + 1])
WITH DISTINCT other, length(p) AS accountDistance
MATCH (other)<-[s:SIGN_IN]-(medium:Medium)
WHERE medium.isBlocked = true AND $startTime < s.createTime AND s.createTime < $endTime
RETURN DISTINCT other.id AS otherId, accountDistance, medium.id AS mediumId, medium.mediumType AS mediumType
ORDER BY accountDistance, otherId, mediumId
