MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WITH c.length / 2048.0 AS x
RETURN count(*) AS comments,
       sum(((((((((((0.11 * x + 0.23) * x + 0.31) * x + 0.47) * x + 0.53) * x + 0.61) * x + 0.79) * x + 0.83) * x + 0.97) * x + 1.01) * x + 1.13)) AS poly
