-- IC13. Single shortest path (SQL/PGQ ANY SHORTEST; no row if there is no path)
SELECT shortestPathLength
FROM GRAPH_TABLE (g
    MATCH p = ANY SHORTEST
        (person1:Person WHERE person1.id = $person1Id)-[k:Person_KNOWS_Person]-{1,}(person2:Person WHERE person2.id = $person2Id)
    COLUMNS (path_length(p) AS shortestPathLength)
);
