// Ladybug has no exp(): e^x is written with the power operator and the double constant e.
MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
RETURN p.browserUsed AS browser,
       sum(ln(c.length + 1.0)) AS sumLn,
       sum(log10(c.length + 1.0)) AS sumLog10,
       sum(2.718281828459045 ^ (c.length / 1000.0)) AS sumExp,
       sum(c.length ^ 0.75) AS sumPow,
       sum(sin(c.length) * sin(c.length) + cos(c.length)) AS sumTrig,
       sum(atan2(c.length, 100.0)) AS sumAtan2
ORDER BY browser
