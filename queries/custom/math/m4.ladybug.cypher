MATCH (c:Comment)-[:REPLY_OF]->(m:Post:Comment)
WHERE abs(c.length - m.length) <= sqrt(m.length) * 2.0
RETURN count(*) AS replies, sum(abs(c.length - m.length) / (m.length + 1.0)) AS relDiff
