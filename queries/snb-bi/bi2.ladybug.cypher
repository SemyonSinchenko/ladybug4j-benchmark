// Q2. Tag evolution
/*
:params { date: datetime('2012-06-01'), tagClass: 'MusicalArtist' }
*/
MATCH (tag:Tag)-[:HAS_TYPE]->(:TagClass {name: $tagClass})
// window 1
OPTIONAL MATCH (message1:Post:Comment)-[:HAS_TAG]->(tag)
  WHERE $date <= message1.creationDate
    AND message1.creationDate < $date + interval('100 days')
WITH tag, count(message1) AS countWindow1
// window 2
OPTIONAL MATCH (message2:Post:Comment)-[:HAS_TAG]->(tag)
  WHERE $date + interval('100 days') <= message2.creationDate
    AND message2.creationDate < $date + interval('200 days')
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
