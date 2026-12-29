SELECT hour(shifted) AS hour, count(*) AS comments, min(shifted) AS first, max(shifted) AS last
FROM (
  SELECT epoch_ms(epoch_ms(cts) + 19800000) AS shifted
  FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[h:Comment_HAS_CREATOR_Person]->(p:Person)
    COLUMNS (c.creationDate AS cts, p.creationDate AS pts, p.birthday AS pbd, p.id AS pid)
)
)
GROUP BY ALL
ORDER BY hour;
