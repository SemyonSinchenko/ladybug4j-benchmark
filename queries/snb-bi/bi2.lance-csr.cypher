MATCH (tag:Tag)-[:HAS_TYPE]->(:TagClass {name: $tagClass})
OPTIONAL MATCH (message1:Post:Comment)-[:HAS_TAG]->(tag)
  WHERE $date <= message1.creationDate
    AND to_epoch_ms(message1.creationDate) < to_epoch_ms($date) + 100 * 86400000
WITH tag, count(message1) AS countWindow1
OPTIONAL MATCH (message2:Post:Comment)-[:HAS_TAG]->(tag)
  WHERE to_epoch_ms($date) + 100 * 86400000 <= to_epoch_ms(message2.creationDate)
    AND to_epoch_ms(message2.creationDate) < to_epoch_ms($date) + 200 * 86400000
WITH
  tag,
  countWindow1,
  count(message2) AS countWindow2
RETURN
  tag.name,
  countWindow1,
  countWindow2,
  abs(countWindow1 - countWindow2) AS diff
ORDER BY
  diff DESC,
  tag.name ASC
LIMIT 100
