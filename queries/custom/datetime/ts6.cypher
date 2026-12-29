MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WITH datetime({epochMillis: c.creationDate.epochMillis + 19800000}) AS shifted
RETURN shifted.hour AS hour, count(*) AS comments, min(shifted) AS first, max(shifted) AS last
ORDER BY hour
