// Ladybug: round() needs an explicit digits argument; round(x, 0) = Neo4j round(x) (half up, x >= 0 here).
MATCH (m:Post:Comment)-[:HAS_CREATOR]->(p:Person)
RETURN p.gender AS gender,
       sum(floor(m.length / 4.0)) AS sumFloor,
       sum(ceil(m.length / 4.0)) AS sumCeil,
       sum(round(m.length / 4.0, 0)) AS sumRound,
       sum(abs(m.length - 100)) AS sumAbs,
       sum(sqrt(m.length)) AS sumSqrt
ORDER BY gender
