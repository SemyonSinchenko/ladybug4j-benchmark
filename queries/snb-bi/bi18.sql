-- Q18. Friend recommendation (SQL/PGQ)
SELECT person1Id, person2Id, count(DISTINCT mutualFriendId) AS mutualFriendCount
FROM GRAPH_TABLE (g
    MATCH (tag:Tag)<-[i1:Person_HAS_INTEREST_Tag]-(person1:Person)-[k1:Person_KNOWS_Person]-(mutualFriend:Person)
          -[k2:Person_KNOWS_Person]-(person2:Person)-[i2:Person_HAS_INTEREST_Tag]->(tag:Tag)
    WHERE tag.name = $tag AND person1.id <> person2.id
    COLUMNS (person1.id AS person1Id, person2.id AS person2Id, mutualFriend.id AS mutualFriendId)
) g
WHERE NOT EXISTS (
    SELECT 1 FROM Person_KNOWS_Person k
    WHERE (k.src = g.person1Id AND k.dst = g.person2Id)
       OR (k.src = g.person2Id AND k.dst = g.person1Id)
)
GROUP BY ALL
ORDER BY mutualFriendCount DESC, person1Id ASC, person2Id ASC
LIMIT 20;
