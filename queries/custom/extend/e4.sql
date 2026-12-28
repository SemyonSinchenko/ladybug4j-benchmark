-- Variable-length REPLY_OF unrolled into its 4 fixed lengths: duckpgq's {1,4} needs one
-- vertex table on both ends (Comment->Message crashes, Message->Message is far too slow).
-- REPLY_OF is a tree, so paths = reached comments, as in the Cypher text.
WITH r AS (
    SELECT pid FROM GRAPH_TABLE (g
        MATCH (post:Post WHERE post.id = $postId)<-[r1:Comment_REPLY_OF_Post]-(c:Comment)-[hc:Comment_HAS_CREATOR_Person]->(p:Person)
        COLUMNS (p.id AS pid))
    UNION ALL
    SELECT pid FROM GRAPH_TABLE (g
        MATCH (post:Post WHERE post.id = $postId)<-[r1:Comment_REPLY_OF_Post]-(c1:Comment)<-[r2:Comment_REPLY_OF_Comment]-(c:Comment)-[hc:Comment_HAS_CREATOR_Person]->(p:Person)
        COLUMNS (p.id AS pid))
    UNION ALL
    SELECT pid FROM GRAPH_TABLE (g
        MATCH (post:Post WHERE post.id = $postId)<-[r1:Comment_REPLY_OF_Post]-(c1:Comment)<-[r2:Comment_REPLY_OF_Comment]-(c2:Comment)<-[r3:Comment_REPLY_OF_Comment]-(c:Comment)-[hc:Comment_HAS_CREATOR_Person]->(p:Person)
        COLUMNS (p.id AS pid))
    UNION ALL
    SELECT pid FROM GRAPH_TABLE (g
        MATCH (post:Post WHERE post.id = $postId)<-[r1:Comment_REPLY_OF_Post]-(c1:Comment)<-[r2:Comment_REPLY_OF_Comment]-(c2:Comment)<-[r3:Comment_REPLY_OF_Comment]-(c3:Comment)<-[r4:Comment_REPLY_OF_Comment]-(c:Comment)-[hc:Comment_HAS_CREATOR_Person]->(p:Person)
        COLUMNS (p.id AS pid))
)
SELECT count(*) AS replies, count(DISTINCT pid) AS repliers FROM r;
