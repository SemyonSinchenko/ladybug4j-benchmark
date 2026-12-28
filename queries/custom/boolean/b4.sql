SELECT count(*) AS posts,
       count(lang) AS withLanguage,
       count(content) AS withContent,
       sum(CASE WHEN content IS NULL THEN 1 ELSE 0 END) AS nullContent,
       sum(CASE WHEN lang IN ('zh', 'tk') THEN 1 WHEN lang IS NULL THEN -1 ELSE 0 END) AS score
FROM GRAPH_TABLE (g
    MATCH (m:Post)-[hc:Post_HAS_CREATOR_Person]->(p:Person)
    WHERE NOT (m.language = 'en' AND m.length > 50)
      AND (m.imageFile IS NULL OR p.gender = 'female')
      AND coalesce(m.language, p.browserUsed) <> 'Firefox'
    COLUMNS (m.language AS lang, m.content AS content)
);
