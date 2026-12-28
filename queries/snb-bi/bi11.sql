-- Q11. Friend triangles (SQL/PGQ)
SELECT count(*) AS "count"
FROM GRAPH_TABLE (g
    MATCH (a:Person)-[k1:Person_KNOWS_Person]-(b:Person)-[k2:Person_KNOWS_Person]-(c:Person)-[k3:Person_KNOWS_Person]-(a:Person),
          (a:Person)-[la:Person_IS_LOCATED_IN_City]->(ca:City)-[pa:City_IS_PART_OF_Country]->(country:Country),
          (b:Person)-[lb:Person_IS_LOCATED_IN_City]->(cb:City)-[pb:City_IS_PART_OF_Country]->(country:Country),
          (c:Person)-[lc:Person_IS_LOCATED_IN_City]->(cc:City)-[pc:City_IS_PART_OF_Country]->(country:Country)
    WHERE country.name = $country
      AND a.id < b.id AND b.id < c.id
      AND $startDate <= k1.creationDate AND k1.creationDate <= $endDate
      AND $startDate <= k2.creationDate AND k2.creationDate <= $endDate
      AND $startDate <= k3.creationDate AND k3.creationDate <= $endDate
    COLUMNS (a.id AS a, b.id AS b, c.id AS c)
);
