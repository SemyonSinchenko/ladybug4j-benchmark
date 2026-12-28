SELECT count(*) AS chains,
       sum(a2 / a1) AS sumRatio,
       sum(a1 * 0.0125 + a2 * 0.0125) AS sumFee,
       max(a1 - a2) AS maxDrop
FROM GRAPH_TABLE (g
    MATCH (a:Account)-[t1:Account_TRANSFER_Account]->(b:Account)-[t2:Account_TRANSFER_Account]->(c:Account)
    WHERE a.id <> b.id AND b.id <> c.id
      AND t2.amount >= t1.amount * 0.5 AND t2.amount <= t1.amount * 1.5
    COLUMNS (t1.amount AS a1, t2.amount AS a2)
);
