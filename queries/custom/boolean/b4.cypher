MATCH (m:Post)-[:HAS_CREATOR]->(p:Person)
WHERE NOT (m.language = 'en' AND m.length > 50)
  AND (m.imageFile IS NULL OR p.gender = 'female')
  AND coalesce(m.language, p.browserUsed) <> 'Firefox'
RETURN count(*) AS posts,
       count(m.language) AS withLanguage,
       count(m.content) AS withContent,
       sum(CASE WHEN m.content IS NULL THEN 1 ELSE 0 END) AS nullContent,
       sum(CASE WHEN m.language IN ['zh', 'tk'] THEN 1 WHEN m.language IS NULL THEN -1 ELSE 0 END) AS score
