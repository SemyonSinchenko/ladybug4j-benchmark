SELECT browser,
       sum(ln(len + 1.0)) AS sumLn,
       sum(log10(len + 1.0)) AS sumLog10,
       sum(exp(len / 1000.0)) AS sumExp,
       sum(pow(len, 0.75)) AS sumPow,
       sum(sin(len) * sin(len) + cos(len)) AS sumTrig,
       sum(atan2(len, 100.0)) AS sumAtan2
FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[hc:Comment_HAS_CREATOR_Person]->(p:Person)
    COLUMNS (p.browserUsed AS browser, c.length AS len)
)
GROUP BY browser
ORDER BY browser;
