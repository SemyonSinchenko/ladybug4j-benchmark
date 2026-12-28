MATCH (person:Person {id: $personId})-[:KNOWS*2..2]-(friend:Person),
       (friend)-[:IS_LOCATED_IN]->(city:City)
WHERE NOT friend=person AND
      NOT EXISTS { MATCH (friend)-[:KNOWS]-(person) }
WITH person, city, friend, date_part('month', friend.birthday) AS bmonth, date_part('day', friend.birthday) AS bday
WHERE  (bmonth=$month AND bday>=21) OR
        (bmonth=($month%12)+1 AND bday<22)
WITH DISTINCT friend, city, person
OPTIONAL MATCH (friend)<-[:HAS_CREATOR]-(post:Post)
WITH friend, city, person, post,
     CASE WHEN post IS NOT NULL AND EXISTS { MATCH (post)-[:HAS_TAG]->(:Tag)<-[:HAS_INTEREST]-(person) }
          THEN 1 ELSE 0 END AS common
WITH friend,
     city,
     count(post) AS postCount,
     sum(common) AS commonPostCount
RETURN friend.id AS personId,
       friend.firstName AS personFirstName,
       friend.lastName AS personLastName,
       commonPostCount - (postCount - commonPostCount) AS commonInterestScore,
       friend.gender AS personGender,
       city.name AS personCityName
ORDER BY commonInterestScore DESC, personId ASC
LIMIT 10
