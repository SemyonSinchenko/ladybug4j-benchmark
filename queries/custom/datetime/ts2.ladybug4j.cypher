// Same query as ts2.ladybug.cypher; only the day-of-week convention differs: Ladybug4j's
// date_part('dayofweek', ...) is Spark's (1 = Sunday ... 7 = Saturday), Ladybug's is 0 = Sunday.
// Both are mapped to ISO (1 = Monday ... 7 = Sunday), as Neo4j's dayOfWeek.
MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WITH c.creationDate AS ts, p.birthday AS b
WITH date_part('dayofweek', ts) AS dow, date_part('week', ts) AS week, date_part('dayofweek', b) AS bdow
RETURN CASE WHEN dow = 1 THEN 7 ELSE dow - 1 END AS dayOfWeek, count(*) AS comments,
       sum(week) AS sumWeek, sum(CASE WHEN bdow = 1 THEN 7 ELSE bdow - 1 END) AS sumBirthDayOfWeek
ORDER BY dayOfWeek
