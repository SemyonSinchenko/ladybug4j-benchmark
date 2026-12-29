MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person)
WITH date(c.creationDate) AS d, p.birthday AS b
RETURN count(*) AS comments,
       sum(duration.inDays(b, d).days) AS sumAgeDays,
       count(CASE WHEN d.month = b.month AND d.day = b.day THEN 1 END) AS onBirthday,
       min(d) AS firstDay, max(d) AS lastDay
