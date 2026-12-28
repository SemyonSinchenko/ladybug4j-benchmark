MATCH (a:Person)-[:KNOWS]-(b:Person)
WHERE (a.lastName + ', ' + a.firstName) < (b.lastName + ', ' + b.firstName)
  AND (b.firstName + ' ' + b.lastName) CONTAINS 'an'
RETURN count(*) AS pairs, max(a.firstName + ' & ' + b.firstName) AS maxPair
