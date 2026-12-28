MATCH (a:Person)-[:KNOWS]-(b:Person)
WHERE (a.gender = 'male'
        AND (b.browserUsed IN ['Chrome', 'Firefox'] OR NOT (b.locationIP STARTS WITH '1')))
   OR (a.gender = 'female'
        AND NOT (b.browserUsed = 'Safari' OR (b.gender = 'female' AND a.browserUsed <> b.browserUsed)))
   OR (NOT (a.browserUsed = 'Opera') AND b.browserUsed = 'Opera' AND a.locationIP < b.locationIP)
RETURN count(*) AS pairs
