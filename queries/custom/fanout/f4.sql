SELECT count(*) AS paths, count(DISTINCT fid) AS friends
FROM GRAPH_TABLE (g
    MATCH (t:Tag WHERE t.name = $tag)<-[ht:Message_HAS_TAG_Tag]-(m:Message)-[hc:Message_HAS_CREATOR_Person]->(p:Person)-[k:Person_KNOWS_Person]-(f:Person)
    COLUMNS (f.id AS fid)
);
