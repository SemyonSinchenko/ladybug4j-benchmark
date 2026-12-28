SELECT tag, count(*) AS posts
FROM GRAPH_TABLE (g
    MATCH (p:Person WHERE p.id = $personId)-[k:Person_KNOWS_Person]-(f:Person)<-[hc:Post_HAS_CREATOR_Person]-(m:Post)-[ht:Post_HAS_TAG_Tag]->(t:Tag)
    WHERE k.creationDate < $knownBefore
    COLUMNS (t.name AS tag)
)
GROUP BY tag
ORDER BY posts DESC, tag
LIMIT 10;
