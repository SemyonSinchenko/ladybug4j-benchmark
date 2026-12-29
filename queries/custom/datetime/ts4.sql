SELECT count(*) AS comments,
       sum(d - b) AS sumAgeDays,
       count(CASE WHEN month(d) = month(b) AND day(d) = day(b) THEN 1 END) AS onBirthday,
       min(d) AS firstDay, max(d) AS lastDay
FROM (
  SELECT CAST(cts AS DATE) AS d, pbd AS b
  FROM GRAPH_TABLE (g
    MATCH (c:Comment)-[h:Comment_HAS_CREATOR_Person]->(p:Person)
    COLUMNS (c.creationDate AS cts, p.creationDate AS pts, p.birthday AS pbd, p.id AS pid)
)
);
