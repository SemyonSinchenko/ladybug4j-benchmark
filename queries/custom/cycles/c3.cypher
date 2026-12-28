MATCH (a:Person)-[:KNOWS]-(b:Person)-[:KNOWS]-(c:Person)-[:KNOWS]-(a)-[:KNOWS]-(d:Person)-[:KNOWS]-(b),
      (c)-[:KNOWS]-(d)
WHERE a.id IN $personIds AND b.id < c.id AND c.id < d.id
RETURN count(*) AS cliques
