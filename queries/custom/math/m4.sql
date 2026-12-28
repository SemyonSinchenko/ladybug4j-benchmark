SELECT count(*) AS replies, sum(abs(clen - mlen) / (mlen + 1.0)) AS relDiff
FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[r:Comment_REPLY_OF_Message]->(m:Message)
    WHERE abs(c.length - m.length) <= sqrt(m.length) * 2.0
    COLUMNS (c.length AS clen, m.length AS mlen)
);
