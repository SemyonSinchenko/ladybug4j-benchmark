MATCH p = (account:Account {id: $id})-[:TRANSFER* TRAIL 1..3 (r, _ | WHERE $startTime < r.createTime AND r.createTime < $endTime)]->(other:Account)
WITH p, other, properties(rels(p), 'createTime') AS ts
WHERE all(i IN range(1, size(ts) - 1) WHERE ts[i] < ts[i + 1])
WITH DISTINCT other, length(p) AS accountDistance
MATCH (other)<-[s:SIGN_IN]-(medium:Medium)
WHERE medium.isBlocked = true AND $startTime < s.createTime AND s.createTime < $endTime
RETURN DISTINCT other.id AS otherId, accountDistance, medium.id AS mediumId, medium.mediumType AS mediumType
ORDER BY accountDistance, otherId, mediumId
