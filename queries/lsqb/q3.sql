SELECT count(*) AS count
FROM GRAPH_TABLE (g
    MATCH (person1:Person)-[ilo1:Person_IS_LOCATED_IN_City]->(city1:City)-[ipo1:City_IS_PART_OF_Country]->(country:Country),
          (person2:Person)-[ilo2:Person_IS_LOCATED_IN_City]->(city2:City)-[ipo2:City_IS_PART_OF_Country]->(country:Country),
          (person3:Person)-[ilo3:Person_IS_LOCATED_IN_City]->(city3:City)-[ipo3:City_IS_PART_OF_Country]->(country:Country),
          (person1:Person)-[k1:Person_KNOWS_Person]-(person2:Person)-[k2:Person_KNOWS_Person]-(person3:Person)-[k3:Person_KNOWS_Person]-(person1:Person)
    COLUMNS (1 AS one)
);
