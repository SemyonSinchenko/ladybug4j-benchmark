SELECT count(*) AS messages, max(len) AS maxLength
FROM GRAPH_TABLE (g
    MATCH (p:Person WHERE p.id = $personId)<-[hc:Message_HAS_CREATOR_Person]-(m:Message)
    WHERE m.creationDate >= $since
    COLUMNS (m.length AS len)
);
