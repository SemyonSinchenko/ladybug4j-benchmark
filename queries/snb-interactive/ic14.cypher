// Q14. Trusted connection paths
// NOT the official Interactive v2 text: the v2 Neo4j implementation needs the Graph Data
// Science library (gds.shortestPath.dijkstra), which Neo4j Community does not ship.
// This implements the Interactive v1 definition of IC14 in plain Cypher: all (unweighted)
// shortest KNOWS paths, each weighted by the interactions between consecutive persons
// (+1.0 per Comment of one replying to a Post of the other, +0.5 per Comment of one
// replying to a Comment of the other). See NOTICE.md and NOTES.md.
/*
:params { person1Id: 14, person2Id: 27 }
*/
MATCH path = allShortestPaths((person1:Person {id: $person1Id})-[:KNOWS*]-(person2:Person {id: $person2Id}))
WITH collect(path) AS paths
UNWIND paths AS p
UNWIND relationships(p) AS k
WITH paths, k
WITH DISTINCT paths, k
UNWIND [[startNode(k), endNode(k)], [endNode(k), startNode(k)]] AS pair
WITH paths, k, pair[0] AS replier, pair[1] AS author
OPTIONAL MATCH (replier)<-[:HAS_CREATOR]-(:Comment)-[:REPLY_OF]->(m:Message)-[:HAS_CREATOR]->(a:Person)
WHERE a = author
WITH paths, k, sum(CASE WHEN m:Post THEN 1.0 WHEN m:Comment THEN 0.5 ELSE 0.0 END) AS w
WITH paths, collect({k: k, w: w}) AS weights
UNWIND paths AS path
RETURN
    [n IN nodes(path) | n.id] AS personIdsInPath,
    reduce(s = 0.0, r IN relationships(path) | s + [x IN weights WHERE x.k = r][0].w) AS pathWeight
ORDER BY pathWeight DESC
