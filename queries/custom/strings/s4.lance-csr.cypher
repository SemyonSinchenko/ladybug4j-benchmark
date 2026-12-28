MATCH (t:Tag)<-[:HAS_TAG]-(m:Post:Comment)
WHERE toLower(t.name) CONTAINS 'king' OR toUpper(t.name) STARTS WITH 'SAINT' OR toLower(t.name) ENDS WITH 'ville'
RETURN toUpper(t.name) AS tag, count(*) AS messages
ORDER BY messages DESC, tag
LIMIT 20
