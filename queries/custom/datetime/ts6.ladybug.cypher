MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WITH epoch_ms(to_epoch_ms(c.creationDate) + 19800000) AS shifted
RETURN date_part('hour', shifted) AS hour, count(*) AS comments, min(shifted) AS first, max(shifted) AS last
ORDER BY hour
