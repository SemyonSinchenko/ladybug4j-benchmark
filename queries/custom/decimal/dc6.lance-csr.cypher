MATCH (:Account)-[t:Transfer]->(:Account)
WITH t.amount AS a,
     CASE WHEN t.amount < 100 THEN 'a-micro'
          WHEN t.amount < 1000 THEN 'b-small'
          WHEN t.amount < 9000 THEN 'c-medium'
          WHEN t.amount < 10000 THEN 'd-near-threshold'
          ELSE 'e-large' END AS band
RETURN band, count(*) AS transfers, sum(toInteger(a * 100)) AS cents
ORDER BY band
