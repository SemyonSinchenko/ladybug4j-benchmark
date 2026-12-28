SELECT count(*) AS paths, count(DISTINCT cid) AS comments
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k:Person_KNOWS_Person]-(b:Person)<-[hc:Comment_HAS_CREATOR_Person]-(c:Comment)
    WHERE starts_with(c.content, 'About ')
      AND (contains(c.content, ' of ') OR ends_with(c.content, '.'))
      AND list_bool_or(list_transform(a.email, lambda e: ends_with(e, '@gmail.com')))
    COLUMNS (c.id AS cid)
);
