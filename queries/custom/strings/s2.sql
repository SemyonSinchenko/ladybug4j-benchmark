SELECT browser, count(*) AS paths
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k:Person_KNOWS_Person]-(b:Person)<-[hc:Comment_HAS_CREATOR_Person]-(c:Comment)
    WHERE regexp_full_match(c.content, '(?i).*(war|battle|army|empire).*')
    COLUMNS (a.browserUsed AS browser)
)
GROUP BY browser
ORDER BY browser;
