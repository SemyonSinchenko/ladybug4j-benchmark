SELECT gender,
       sum(floor(len / 4.0)) AS sumFloor,
       sum(ceil(len / 4.0)) AS sumCeil,
       sum(round(len / 4.0)) AS sumRound,
       sum(abs(len - 100)) AS sumAbs,
       sum(sqrt(len)) AS sumSqrt
FROM GRAPH_TABLE (g
    MATCH (m:Message)-[hc:Message_HAS_CREATOR_Person]->(p:Person)
    COLUMNS (p.gender AS gender, m.length AS len)
)
GROUP BY gender
ORDER BY gender;
