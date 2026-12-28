SELECT tag, count(*) AS messages
FROM GRAPH_TABLE (g
    MATCH (t:Tag)<-[ht:Message_HAS_TAG_Tag]-(m:Message)
    WHERE contains(lower(t.name), 'king') OR starts_with(upper(t.name), 'SAINT') OR ends_with(lower(t.name), 'ville')
    COLUMNS (upper(t.name) AS tag)
)
GROUP BY tag
ORDER BY messages DESC, tag
LIMIT 20;
