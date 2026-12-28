MATCH (n:Post) OPTIONAL MATCH (n)<-[:LIKES]-(x:Person)
WITH n, count(x) AS d
RETURN 'Post<-LIKES' AS degreeOf, count(*) AS nodes, avg(d) AS avgDegree, max(d) AS maxDegree
UNION ALL
MATCH (n:Comment) OPTIONAL MATCH (n)<-[:LIKES]-(x:Person)
WITH n, count(x) AS d
RETURN 'Comment<-LIKES' AS degreeOf, count(*) AS nodes, avg(d) AS avgDegree, max(d) AS maxDegree
UNION ALL
MATCH (n:Forum) OPTIONAL MATCH (n)-[:HAS_MEMBER]->(x:Person)
WITH n, count(x) AS d
RETURN 'Forum-HAS_MEMBER->' AS degreeOf, count(*) AS nodes, avg(d) AS avgDegree, max(d) AS maxDegree
UNION ALL
MATCH (n:Tag) OPTIONAL MATCH (n)<-[:HAS_INTEREST]-(x:Person)
WITH n, count(x) AS d
RETURN 'Tag<-HAS_INTEREST' AS degreeOf, count(*) AS nodes, avg(d) AS avgDegree, max(d) AS maxDegree
UNION ALL
MATCH (n:Person) OPTIONAL MATCH (n)-[:KNOWS]-(x:Person)
WITH n, count(x) AS d
RETURN 'Person-KNOWS-' AS degreeOf, count(*) AS nodes, avg(d) AS avgDegree, max(d) AS maxDegree
