-- IC14. Trusted connection paths (Interactive v1 definition, see ic14.cypher / NOTES.md):
-- all unweighted shortest KNOWS paths, weighted by reply interactions.
-- Path length via SQL/PGQ ANY SHORTEST, path enumeration over the layered BFS DAG in SQL.
WITH RECURSIVE
k AS (SELECT src AS a, dst AS b FROM Person_KNOWS_Person
      UNION ALL SELECT dst, src FROM Person_KNOWS_Person),
len AS (
    SELECT d
    FROM GRAPH_TABLE (g
        MATCH p = ANY SHORTEST
            (person1:Person WHERE person1.id = $person1Id)-[x:Person_KNOWS_Person]-{1,}(person2:Person WHERE person2.id = $person2Id)
        COLUMNS (path_length(p) AS d))),
fwd_r(n, d) AS (
    SELECT CAST($person1Id AS BIGINT), 0
    UNION
    SELECT k.b, fwd_r.d + 1 FROM fwd_r JOIN k ON k.a = fwd_r.n WHERE fwd_r.d < (SELECT d FROM len)),
fwd AS (SELECT n, min(d) AS d FROM fwd_r GROUP BY n),
bwd_r(n, d) AS (
    SELECT CAST($person2Id AS BIGINT), 0
    UNION
    SELECT k.b, bwd_r.d + 1 FROM bwd_r JOIN k ON k.a = bwd_r.n WHERE bwd_r.d < (SELECT d FROM len)),
bwd AS (SELECT n, min(d) AS d FROM bwd_r GROUP BY n),
dag AS (
    SELECT k.a AS u, k.b AS v
    FROM k
    JOIN fwd fu ON fu.n = k.a
    JOIN fwd fv ON fv.n = k.b AND fv.d = fu.d + 1
    JOIN bwd bv ON bv.n = k.b AND bv.d = (SELECT d FROM len) - fv.d),
weighted AS (
    SELECT dag.u, dag.v,
        (SELECT count(*)
         FROM Comment_HAS_CREATOR_Person cc
         JOIN Comment_REPLY_OF_Post r ON r.src = cc.src
         JOIN Post_HAS_CREATOR_Person pc ON pc.src = r.dst
         WHERE (cc.dst = dag.u AND pc.dst = dag.v) OR (cc.dst = dag.v AND pc.dst = dag.u)) * 1.0
      + (SELECT count(*)
         FROM Comment_HAS_CREATOR_Person cc
         JOIN Comment_REPLY_OF_Comment r ON r.src = cc.src
         JOIN Comment_HAS_CREATOR_Person pc ON pc.src = r.dst
         WHERE (cc.dst = dag.u AND pc.dst = dag.v) OR (cc.dst = dag.v AND pc.dst = dag.u)) * 0.5 AS w
    FROM dag),
paths(ids, n, w) AS (
    SELECT [CAST($person1Id AS BIGINT)], CAST($person1Id AS BIGINT), CAST(0 AS DOUBLE)
    WHERE EXISTS (SELECT 1 FROM len)
    UNION ALL
    SELECT list_append(paths.ids, weighted.v), weighted.v, paths.w + weighted.w
    FROM paths JOIN weighted ON weighted.u = paths.n)
SELECT ids AS personIdsInPath, w AS pathWeight
FROM paths
WHERE n = $person2Id AND len(ids) = (SELECT d FROM len) + 1
ORDER BY pathWeight DESC;
