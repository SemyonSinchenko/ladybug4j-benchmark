SELECT size, count(*) AS comments
FROM GRAPH_TABLE (g
    MATCH (m:Comment)-[ht:Comment_HAS_TAG_Tag]->(t:Tag)
    WHERE t.name IN ('Adolf_Hitler', 'Augustine_of_Hippo', 'Genghis_Khan', 'Wolfgang_Amadeus_Mozart', 'Muammar_Gaddafi',
                     'Sonia_Gandhi', 'Imelda_Marcos', 'Mariano_Rivera', 'Hamid_Karzai', 'Napoleon', 'Pablo_Picasso',
                     'Frank_Sinatra', 'Elizabeth_II', 'George_W._Bush', 'Barack_Obama', 'Fidel_Castro', 'Mao_Zedong',
                     'Joseph_Stalin', 'Winston_Churchill', 'Jesus', 'Aristotle', 'Plato', 'Charles_Darwin', 'Isaac_Newton')
      AND NOT m.browserUsed IN ('Internet Explorer', 'Opera')
      AND (m.length IN (1, 2, 3, 4, 5, 6, 7, 8, 9, 10) OR NOT starts_with(m.locationIP, '1'))
    COLUMNS (CASE WHEN m.length < 10 THEN 'short' WHEN m.length < 100 THEN 'medium' ELSE 'long' END AS size)
)
GROUP BY size
ORDER BY size;
